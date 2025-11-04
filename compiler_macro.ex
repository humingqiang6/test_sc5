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