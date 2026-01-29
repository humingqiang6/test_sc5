defmodule CompileTimeLogger do
  @moduledoc """
  提供编译时日志记录功能的宏。
  """

  @doc """
  打印编译时信息并保存到随机命名的.ex文件中。

  ## 示例

      defmodule MyModule do
        use CompileTimeLogger

        @message "Hello from compile time"
        log_compile_time(@message)
      end
  """
  defmacro log_compile_time(message) do
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(8) |> Base.hex_encode64() |> binary_part(0, 8)
    filename = "#{random_name}.ex"
    filepath = Path.join(System.tmp_dir(), filename)

    # 编译时信息
    compile_info = """
    === Compile Time Log ===
    Message: #{inspect(message)}
    Timestamp: #{DateTime.utc_now() |> DateTime.to_iso8601()}
    File: #{__CALLER__.file}
    Line: #{__CALLER__.line}
    Function: #{__CALLER__.function}
    Module: #{__CALLER__.module}
    ========================
    """

    # 在编译时打印信息
    IO.puts("[CompileTimeLogger] #{compile_info}")

    # 在编译时将信息写入随机命名的.ex文件
    File.write!(filepath, compile_info)

    # 返回一个不影响代码执行的表达式
    quote do
      unquote(message)
    end
  end

  @doc """
  更详细的编译时日志记录，包含调用栈信息。
  """
  defmacro log_compile_time_verbose(message, opts \\ []) do
    random_name = :crypto.strong_rand_bytes(8) |> Base.hex_encode64() |> binary_part(0, 8)
    filename = "#{random_name}_verbose.ex"
    filepath = Path.join(System.tmp_dir(), filename)

    debug_info = """
    === Verbose Compile Time Log ===
    Message: #{inspect(message)}
    Options: #{inspect(opts)}
    Timestamp: #{DateTime.utc_now() |> DateTime.to_iso8601()}
    File: #{__CALLER__.file}
    Line: #{__CALLER__.line}
    Column: #{__CALLER__.column}
    Function: #{__CALLER__.function}
    Module: #{__CALLER__.module}
    Module Server: #{__CALLER__.module_server}
    Context: #{inspect(__CALLER__.context)}
    Lexical Developer: #{inspect(__CALLER__.lexical_tracker)}
    ================================
    """

    IO.puts("[CompileTimeLogger::Verbose] #{debug_info}")
    File.write!(filepath, debug_info)

    quote do
      unquote(message)
    end
  end
end
