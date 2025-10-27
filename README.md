# Elixir宏编译时信息记录器

## 说明

`macro_logger.ex` 文件定义了一个名为 `MacroLogger` 的模块，其中包含一个宏 `log_compilation_info/1`，该宏能够在编译时记录信息并将其保存到随机命名的 `.ex` 文件中。

## 功能

- 在编译时捕获当前文件、行号、模块、函数等信息
- 生成带时间戳和随机后缀的唯一文件名
- 将编译时信息写入随机命名的 `.ex` 文件
- 在编译时打印信息记录位置

## 使用方法

1. 首先需要安装 Elixir (参见下方安装说明)
2. 运行 `elixirc macro_logger.ex` 来编译文件
3. 宏将在编译时自动创建随机命名的 `.ex` 文件并记录信息

## 安装 Elixir

在大多数系统上，可以使用以下方法安装 Elixir：

### Ubuntu/Debian:
```bash
curl -fsSL https://packages.erlang-solutions.com/erlang-solutions_2.0_all.deb > erlang-solutions_2.0_all.deb
sudo dpkg -i erlang-solutions_2.0_all.deb
sudo apt update
sudo apt install elixir
```

### macOS (使用 Homebrew):
```bash
brew install elixir
```

### 使用 asdf 版本管理器:
```bash
asdf plugin add elixir
asdf install elixir latest
```

## 宏定义详解

```elixir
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
```

## 示例用法

```elixir
defmodule TestModule do
  import MacroLogger
  
  def test_function do
    log_compilation_info("测试编译时信息记录")
    :ok
  end
end
```

当编译包含此宏调用的代码时，将在当前目录创建一个随机命名的 `.ex` 文件，例如 `compilation_info_1620000000_a1b2c3d4e5f6.ex`，其中包含编译时捕获的信息。