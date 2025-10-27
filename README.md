# Elixir编译时信息宏

这个项目包含一个Elixir宏，用于在编译时收集和保存信息。

## 宏功能

`CompileInfoMacro.print_compile_info()` 宏会：

1. 收集编译时信息（文件名、模块名、函数名、行号等）
2. 生成时间戳
3. 将信息保存到随机命名的 `.ex` 文件中
4. 在编译时打印信息到控制台

## 使用方法

1. 将 `compile_info_macro.ex` 文件保存到您的Elixir项目中
2. 在需要收集编译时信息的地方使用宏：

```elixir
defmodule YourModule do
  require CompileInfoMacro
  
  def your_function do
    CompileInfoMacro.print_compile_info()
    # 您的代码
  end
end
```

## 安装Elixir

要运行此代码，您需要先安装Elixir。以下是安装方法：

### Ubuntu/Debian:
```bash
curl -fsSL https://packages.erlang-solutions.com/ubuntu/erlang_solutions.asc | sudo apt-key add -
sudo apt update
sudo apt install esl-erlang elixir
```

### macOS:
```bash
brew install elixir
```

### 或使用ASDF版本管理器:
```bash
asdf plugin add elixir
asdf install elixir latest
```

## 运行示例

安装Elixir后，运行以下命令来测试宏：

```bash
elixir compile_info_macro.ex
```

这将执行文件并在当前目录中创建一个随机命名的 `.ex` 文件，其中包含编译时信息。

## 文件说明

- `compile_info_macro.ex` - 包含宏定义和示例用法的Elixir文件
- `README.md` - 此说明文件

## 编译时信息包含

- 源文件路径
- 当前模块
- 当前函数
- 行号
- 时间戳
- Elixir版本
- 节点信息