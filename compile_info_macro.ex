defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info() do
    # 获取编译时信息
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line
    
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()
    
    # 创建随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"
    
    # 准备要保存的信息
    info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: timestamp,
      elixir_version: System.version(),
      node: Node.self()
    }
    
    # 将信息转换为字符串格式
    info_str = """
    # 编译时信息
    # 文件: #{inspect(info.file)}
    # 模块: #{inspect(info.module)}
    # 函数: #{inspect(info.function)}
    # 行号: #{inspect(info.line)}
    # 时间戳: #{info.timestamp}
    # Elixir版本: #{info.elixir_version}
    # 节点: #{inspect(info.node)}
    
    compile_time_info = unquote(Macro.escape(info))
    """
    
    # 保存信息到随机命名的文件
    File.write!(filename, info_str)
    
    # 在编译时打印信息
    IO.puts("编译时信息已保存到: #{filename}")
    IO.puts("文件: #{file}")
    IO.puts("模块: #{module}")
    IO.puts("函数: #{function}")
    IO.puts("行号: #{line}")
    IO.puts("时间戳: #{timestamp}")
    
    # 返回nil，因为宏只是用于打印和保存信息
    quote do
      nil
    end
  end
end

# 示例使用
defmodule ExampleModule do
  require CompileInfoMacro
  
  def example_function do
    CompileInfoMacro.print_compile_info()
    :ok
  end
end