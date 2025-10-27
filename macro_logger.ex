defmodule MacroLogger do
  defmacro log_compilation_info(description) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    function = __CALLER__.function
    time = DateTime.utc_now()
    
    # 生成随机文件名
    random_name = random_filename()
    file_path = Path.join(File.cwd!(), "#{random_name}.ex")
    
    # 构建要写入的信息
    content = """
    # 编译时信息记录
    # 描述: #{description}
    # 文件: #{file}
    # 行号: #{line}
    # 模块: #{inspect(module)}
    # 函数: #{inspect(function)}
    # 时间: #{time}
    # 随机文件名: #{random_name}
    """
    
    # 将信息写入随机命名的文件
    File.write!(file_path, content)
    
    # 在编译时打印信息
    IO.puts("编译时信息已记录到: #{file_path}")
    
    quote do
      IO.puts("运行时调用: #{unquote(description)}")
    end
  end
  
  defp random_filename do
    timestamp = System.system_time(:second)
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    "compilation_info_#{timestamp}_#{random_suffix}"
  end
end

# 使用示例
defmodule TestModule do
  import MacroLogger
  
  def test_function do
    log_compilation_info("测试编译时信息记录")
    :ok
  end
end