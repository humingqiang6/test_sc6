defmodule CompileInfo do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info do
    # 获取当前时间戳
    timestamp = System.system_time(:second)
    # 生成随机数
    random_num = :rand.uniform(1000000)
    # 创建随机文件名
    filename = "compile_info_#{timestamp}_#{random_num}.ex"
    
    # 收集编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      timestamp: timestamp,
      random_id: random_num
    }

    # 打印信息到控制台
    IO.puts("编译时信息:")
    IO.puts("- 文件: #{inspect(compile_info.file)}")
    IO.puts("- 模块: #{inspect(compile_info.module)}")
    IO.puts("- 函数: #{inspect(compile_info.function)}")
    IO.puts("- 行号: #{inspect(compile_info.line)}")
    IO.puts("- 时间戳: #{inspect(compile_info.timestamp)}")
    IO.puts("- 随机ID: #{inspect(compile_info.random_id)}")

    # 将信息写入随机命名的文件
    file_content = """
    # 编译时信息
    # 生成时间: #{DateTime.to_string(DateTime.from_unix!(compile_info.timestamp))}
    
    %{
      file: #{inspect(compile_info.file)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      line: #{inspect(compile_info.line)},
      timestamp: #{inspect(compile_info.timestamp)},
      random_id: #{inspect(compile_info.random_id)}
    }
    """

    File.write(filename, file_content)
    IO.puts("编译信息已保存到: #{filename}")

    # 返回一个简单的值，因为宏必须返回有效的Elixir表达式
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule Example do
  use CompileInfo
  
  def test_function do
    print_compile_info()
  end
end

# 测试宏
IO.puts("\n--- 测试宏 ---")
Example.test_function()