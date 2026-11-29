# MyGame2

一个使用 CMake 构建的 C++ 项目。目前程序运行后输出 `Hello, World!`。

构建配置已接入 OpenGL、GLFW 和 FreeImage，并附带示例图片、模型数据和着色器；当前入口程序尚未使用这些资源进行渲染。

## 环境要求

- CMake 4.5 或更高版本
- 支持 C++11 的编译器（例如 Visual Studio 的 MSVC）
- 系统 OpenGL 开发库

项目在 `include/GLFW` 中提供 GLFW 头文件，在 `lib/msvc`、`lib/apple` 和 `lib/mingw` 中存放预编译依赖。CMake 按 MSVC、Apple 或 MinGW 环境选择库；Apple 环境还会链接 Cocoa、IOKit、CoreFoundation 和 CoreVideo 框架。预编译库需要与编译器及目标架构匹配。

MinGW 目录目前未提供配置所需的 `libfreeimage.a`，使用 MinGW 前需补齐该库。Windows MSVC 运行所需的 `glfw3.dll` 和 `FreeImage.dll` 已放在 `bin` 中。

在 Windows 上使用 MSVC 时，请在 Visual Studio Developer Command Prompt 中执行以下命令。

## 构建与运行

在项目根目录运行：

```bat
.\make.bat
```

脚本依次配置 CMake、构建 Debug 版本，然后运行 `bin\MyGame2.exe`。

也可以手动执行构建：

```bat
cmake -S . -B build
cmake --build build --config Debug
```

构建 Release 版本：

```bat
cmake --build build --config Release
```

以上命令适用于 Visual Studio 等多配置生成器。使用 Ninja 等单配置生成器时，在配置阶段通过 `-DCMAKE_BUILD_TYPE=Debug` 或 `-DCMAKE_BUILD_TYPE=Release` 选择构建类型，例如：

```bat
cmake -S . -B build-ninja -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build-ninja
```

## 运行

默认可执行文件输出目录为项目根目录的 `bin`。Debug 和 Release 均直接输出到该目录，先后构建时会覆盖同名文件。使用 Visual Studio 等多配置生成器构建其他配置（如 RelWithDebInfo）时，输出位于 `bin/<配置名>/`；单配置生成器的输出直接位于 `bin`。在 Windows 上运行 Debug 或 Release 版本：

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
├── make.bat         # Windows 构建并运行脚本
├── README.md        # 项目说明
├── bin/             # 可执行文件、Windows DLL 和运行资源
│   └── media/
│       ├── image/   # 示例图片
│       ├── object/  # 模型数据
│       └── shader/  # GLSL 顶点与片段着色器
├── build/           # CMake 构建目录
├── include/GLFW/    # GLFW 头文件
├── lib/             # apple、mingw、msvc 平台的预编译库
└── src/
    └── main.cpp     # 程序入口
```
