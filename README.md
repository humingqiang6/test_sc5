# Elixir 编译时宏示例

## 说明

本项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `compiler_macro.ex`: 包含宏定义的模块
- `example_usage.ex`: 演示如何使用宏的示例文件

## 宏功能

`CompilerMacro.print_and_save/1` 宏的功能：

1. 在编译时接收一个消息参数
2. 生成一个随机的文件名（使用加密安全的随机字节）
3. 将消息内容和时间戳写入随机命名的.ex文件
4. 在编译时打印消息到控制台

## 代码解释

### 宏定义

```elixir
defmodule CompilerMacro do
  @moduledoc """
  定义一个宏，用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save(message) do
    # 生成随机文件名
    random_name = 
      :crypto.strong_rand_bytes(10)
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")
    
    # 获取当前时间戳用于记录
    timestamp = DateTime.utc_now() |> to_string()
    
    # 准备要保存的内容
    content = """
    # 编译时生成的文件
    # 生成时间: #{timestamp}
    # 消息内容: #{inspect(message)}
    
    # 文件名: #{random_name}
    """
    
    # 打印编译时信息
    IO.puts("编译时信息: #{inspect(message)}")
    IO.puts("已保存到文件: #{random_name}")
    
    # 将信息保存到随机命名的文件中
    File.write!(random_name, content)
    
    # 返回nil，因为宏只是用于副作用
    quote do
      nil
    end
  end
end
```

### 使用示例

```elixir
defmodule Example do
  require CompilerMacro

  # 使用宏在编译时打印信息并保存到随机文件
  CompilerMacro.print_and_save("这是编译时信息")
  
  def hello do
    "world"
  end
end
```

## 如何运行

如果有Elixir环境，可以使用以下命令运行：

```bash
cd /workspace
elixirc compiler_macro.ex
elixir example_usage.ex
```

这将编译宏模块，然后运行示例文件。在编译时，宏会执行并打印信息，同时创建一个随机命名的.ex文件。

## 宏的工作原理

1. 宏在编译时展开，而不是在运行时执行
2. `:crypto.strong_rand_bytes(10)` 生成10个随机字节
3. `Base.encode16(case: :lower)` 将字节转换为小写十六进制字符串
4. `File.write!` 将内容写入文件
5. `IO.puts` 在编译时输出信息到控制台