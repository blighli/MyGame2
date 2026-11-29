# MyGame2

一个使用 CMake 构建的 C++ 项目。目前程序运行后输出 `Hello, World!`。

## 环境要求

- CMake 4.5 或更高版本
- 支持 C++11 的编译器（例如 Visual Studio 的 MSVC）

在 Windows 上使用 MSVC 时，请在 Visual Studio Developer Command Prompt 中执行以下命令。

## 构建

在项目根目录运行：

```bat
make.bat
```

也可以手动执行：

```bat
cmake -S . -B build
cmake --build build --config Debug
```

## 运行

构建完成后，可执行文件输出到项目根目录的 `bin` 目录（各构建配置共用该目录）。在 Windows 上运行：

```bat
.\bin\MyGame2.exe
```

预期输出：

```text
Hello, World!
```

## 项目结构

```text
MyGame2/
├── CMakeLists.txt   # CMake 项目配置
├── make.bat         # Windows 构建脚本
├── README.md        # 项目说明
├── bin/             # 构建生成的可执行文件
├── build/           # CMake 构建目录
├── include/         # 头文件搜索目录（按需创建）
└── src/
    └── main.cpp     # 程序入口
```
