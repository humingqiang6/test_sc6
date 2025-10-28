# Dart 网络数据获取和保存工具

这个工具包含一个异步函数，可以从网络获取数据并保存到随机命名的.dart文件中。

## 功能特点

- 异步获取网络数据
- 生成随机文件名以避免冲突
- 自动创建输出目录
- 错误处理机制

## 代码结构

`network_data_fetcher.dart` 文件包含以下主要函数：

- `fetchAndSaveNetworkData(String url)` - 主异步函数，获取网络数据并保存到随机命名的.dart文件
- `_generateRandomFileName()` - 生成随机文件名的辅助函数
- `main()` - 示例用法

## 如何使用

1. 首先确保你的系统已安装Dart SDK
2. 安装依赖：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码说明

- 使用 `http` 包进行网络请求
- 使用 `dart:io` 和 `dart:math` 进行文件操作和随机数生成
- 生成的文件将保存在 `output/` 目录下，文件扩展名为 `.dart`
- 随机文件名由10个随机字符组成

## 示例

程序使用示例API `https://jsonplaceholder.typicode.com/posts/1` 来演示功能。你可以修改URL来获取不同的网络数据。