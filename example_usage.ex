defmodule Example do
  require CompilerMacro

  # 使用宏在编译时打印信息并保存到随机文件
  CompilerMacro.print_and_save("这是编译时信息")
  
  def hello do
    "world"
  end
end