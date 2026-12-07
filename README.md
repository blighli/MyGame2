# MyGame2

一个使用 CMake 构建的 C++ 项目。目前程序运行后输出 `Hello, World!`。

构建配置已接入 OpenGL、GLFW 和 FreeImage，并附带示例图片、模型数据和着色器；当前入口程序尚未使用这些资源进行渲染。

## 环境要求

- CMake 3.28 或更高版本（以 `PATH` 中排在前面的 `cmake` 为准）
- Ninja（需在 `PATH` 中）
- 支持 C++11 的编译器（例如 Visual Studio 的 MSVC）
- 系统 OpenGL 开发库

项目在 `include/GLFW` 中提供 GLFW 头文件，在 `lib/msvc`、`lib/apple` 和 `lib/mingw` 中存放预编译依赖。CMake 按 MSVC、Apple 或 MinGW 环境选择库；Apple 环境还会链接 Cocoa、IOKit、CoreFoundation 和 CoreVideo 框架。预编译库需要与编译器及目标架构匹配。

MinGW 目录目前未提供配置所需的 `libfreeimage.a`，使用 MinGW 前需补齐该库。Windows MSVC 运行所需的 `glfw3.dll` 和 `FreeImage.dll` 已放在 `bin` 中。

Ninja 需要 `PATH` 中有 MSVC 的 `cl.exe`：`make.bat` 会自己加载 `vcvars64.bat`，手动执行命令时则要在 Visual Studio Developer Command Prompt 中运行。缺少 MSVC 环境时，CMake 可能改用 `PATH` 中的 MinGW 编译器（例如 Qt 自带的 `g++`），从而走 `lib/mingw` 分支，并因缺少 `libfreeimage.a` 而报 `FreeImage-NOTFOUND`。

## 构建与运行

在项目根目录运行：

```bat
.\make.bat
```

脚本先删除已有的 `build` 目录、加载 MSVC 环境（`vcvars64.bat`），再用 Ninja 配置 Debug 版本并构建，最后运行 `bin\MyGame2.exe`。每次都删 `build`，是因为 CMake 不允许在已有缓存的目录里更换生成器或编译器。

也可以手动执行构建：

```bat
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build
```

构建 Release 版本：

```bat
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

`build` 使用 Ninja 单配置生成器，构建类型在配置阶段通过 `-DCMAKE_BUILD_TYPE` 选择。Ninja 生成器会产出 `compile_commands.json`，VS Code 中的 clangd 依赖它提供符号跳转和补全。只有 Makefile 和 Ninja 生成器会产出该文件，`CMakeLists.txt` 里的 `CMAKE_EXPORT_COMPILE_COMMANDS` 在 Visual Studio 生成器下会被忽略。

如需生成 Visual Studio 解决方案，请使用单独的目录，避免覆盖 `build`（该目录不会产出 `compile_commands.json`）：

```bat
cmake -S . -B build-vs -G "Visual Studio 17 2022"
cmake --build build-vs --config Debug
```

## 运行

可执行文件输出到项目根目录的 `bin`，不同构建类型会覆盖同名文件。在 Windows 上运行：

```bat
.\bin\MyGame2.exe
```

预期输出：

```text
Hello, World!
```

## VS Code

工作区使用 clangd 提供符号跳转、补全和诊断，配置在 `.vscode/settings.json`：

- `--compile-commands-dir` 指向 `build`，clangd 从 `build/compile_commands.json` 读取编译选项。
- Microsoft C/C++ 扩展的 IntelliSense 已关闭（`C_Cpp.intelliSenseEngine`），避免和 clangd 重复；该扩展的调试功能不受影响。这一项和 `clangd.path` 写在 VS Code 用户设置里，对所有项目生效。

`compile_commands.json` 只在 CMake 配置时生成，所以新增源文件或改动 `CMakeLists.txt` 后需要重新配置，clangd 才能识别。重新配置同样需要 MSVC 环境，最省事的是重跑 `.\make.bat`；在 Developer Command Prompt 中可手动执行：

```bat
cmake -S . -B build -G Ninja
```

## 项目结构

```text
MyGame2/
├── .vscode/         # VS Code 工作区设置
├── CMakeLists.txt   # CMake 项目配置
├── make.bat         # Windows 构建并运行脚本
├── README.md        # 项目说明
├── bin/             # 可执行文件、Windows DLL 和运行资源
│   └── media/
│       ├── image/   # 示例图片
│       ├── object/  # 模型数据
│       └── shader/  # GLSL 顶点与片段着色器
├── build/           # CMake 构建目录（Ninja）
├── include/GLFW/    # GLFW 头文件
├── lib/             # apple、mingw、msvc 平台的预编译库
└── src/
    └── main.cpp     # 程序入口
```
