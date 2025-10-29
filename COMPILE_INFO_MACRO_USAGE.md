# Elixir 编译时信息宏使用说明

## 文件内容

`compile_info_macro.ex` 文件包含一个名为 `CompileInfo` 的模块，其中定义了一个宏 `print_compile_info`，它可以：

1. 收集编译时信息（文件名、模块名、函数名、行号等）
2. 在控制台打印这些信息
3. 将信息保存到随机命名的 `.ex` 文件中

## 宏功能说明

```elixir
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
```

## 如何运行

要运行此代码，您需要安装 Elixir。在终端中执行以下命令：

```bash
# 安装 Elixir (如果尚未安装)
# Ubuntu/Debian:
# curl -fsSL https://packages.erlang-solutions.com/erlang-solutions_2.0_all.deb > erlang-solutions_2.0_all.deb
# sudo dpkg -i erlang-solutions_2.0_all.deb
# sudo apt update
# sudo apt install elixir

# 运行代码
elixir compile_info_macro.ex
```

## 预期输出

运行代码后，您应该会看到类似以下的输出：

```
编译时信息:
- 文件: "/workspace/compile_info_macro.ex"
- 模块: Example
- 函数: {:test_function, 0}
- 行号: 34
- 时间戳: 1678886400
- 随机ID: 123456
编译信息已保存到: compile_info_1678886400_123456.ex

--- 测试宏 ---
```

同时，会生成一个类似 `compile_info_1678886400_123456.ex` 的文件，其中包含编译时收集的信息。

## 示例用法

```elixir
defmodule Example do
  use CompileInfo
  
  def test_function do
    print_compile_info()
  end
end

# 测试宏
IO.puts("\n--- 测试宏 ---")
Example.test_function()
```