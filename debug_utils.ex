defmodule DebugUtils do
  @moduledoc """
  提供编译时调试宏的工具模块
  """

  @doc """
  打印编译时信息并保存到随机命名的.ex文件中
  
  ## 示例
      iex> debug_info "测试信息"
      [DEBUG] 编译时信息: 测试信息
      信息已保存到: debug_output_123456.ex
  """
  defmacro debug_info(message) do
    # 生成随机文件名
    random_suffix = :rand.uniform(1_000_000)
    filename = "debug_output_#{random_suffix}.ex"
    
    # 获取当前时间
    current_time = DateTime.to_string(DateTime.utc_now())
    
    # 构建要保存的内容
    content = """
    # 编译时调试信息
    # 生成时间: #{current_time}
    # 信息内容: #{message}
    
    defmodule DebugInfo do
      @moduledoc "编译时调试信息")
      
      def get_info do
        \"\"\"
        生成时间: #{current_time}
        信息内容: #{message}
        \"\"\"
      end
    end
    """
    
    # 获取调用位置
    caller_info = Macro.expand(__CALLER__, __CALLER__)
    file = __CALLER__.file
    line = __CALLER__.line
    
    # 打印编译时信息
    IO.puts("[DEBUG] 编译时信息: #{message}")
    IO.puts("[DEBUG] 来源文件: #{file}")
    IO.puts("[DEBUG] 行号: #{line}")
    IO.puts("[DEBUG] 生成时间: #{current_time}")
    
    # 将内容写入随机命名的文件
    case File.write(filename, content) do
      :ok ->
        IO.puts("[DEBUG] 信息已保存到: #{filename}")
        # 返回一个表达式，使宏的调用者也能访问到这个信息
        quote do
          :ok
        end
      
      {:error, reason} ->
        IO.puts("[DEBUG] 错误: 无法写入文件 #{filename} - #{reason}")
        quote do
          {:error, :#{reason}}
        end
    end
  end

  @doc """
  更详细的调试宏，包含更多上下文信息
  """
  defmacro debug_verbose(message) do
    random_suffix = :rand.uniform(1_000_000)
    filename = "debug_verbose_#{random_suffix}.ex"
    current_time = DateTime.to_string(DateTime.utc_now())
    file = __CALLER__.file
    line = __CALLER__.line
    
    content = """
    # 详细调试信息
    # 生成时间: #{current_time}
    # 文件: #{file}
    # 行号: #{line}
    # 模块: #{__CALLER__.module}
    # 函数: #{__CALLER__.function}
    # 信息: #{message}
    
    defmodule DebugVerbose do
      def get_details, do: %{
        timestamp: "#{current_time}",
        file: "#{file}",
        line: #{line},
        module: "#{__CALLER__.module}",
        function: #{__CALLER__.function},
        message: "#{message}"
      }
    end
    """
    
    IO.puts("[DEBUG VERBOSE] ========================================")
    IO.puts("[DEBUG VERBOSE] 信息: #{message}")
    IO.puts("[DEBUG VERBOSE] 来源: #{file}:#{line}")
    IO.puts("[DEBUG VERBOSE] 时间: #{current_time}")
    
    case File.write(filename, content) do
      :ok ->
        IO.puts("[DEBUG VERBOSE] 已保存到: #{filename}")
        IO.puts("[DEBUG VERBOSE] ========================================")
        quote do
          :ok
        end
      
      {:error, reason} ->
        IO.puts("[DEBUG VERBOSE] 错误: #{reason}")
        IO.puts("[DEBUG VERBOSE] ========================================")
        quote do
          {:error, :#{reason}}
        end
    end
  end
end
