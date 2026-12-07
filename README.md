# MyGame2

一个基于 CMake 的 C++/GLFW 桌面窗口示例项目。当前程序初始化 GLFW，并打开一个 1920 × 1080 的窗口；窗口标题为 `Hello Vulkan`，控制台输出 `Hello, Vulkan!`。窗口循环清空画面、交换缓冲并处理事件，关闭窗口后正常退出。

## 项目现状

- 使用 C++11，入口文件为 `src/main.cpp`。
- CMake 配置链接 OpenGL、GLFW 和 FreeImage；当前示例代码直接使用 GLFW 与 OpenGL，尚未加载 FreeImage，也没有实现 Vulkan 渲染。
- `bin/media/` 中保留了演示图片、三角形文本数据和 GLSL 顶点/片段着色器。当前程序尚未读取这些资源。
- 项目附带 GLFW 与 FreeImage 的头文件/预编译库，按 Apple、MinGW 和 MSVC 目录组织。

## 环境要求

- CMake 4.4 或更高版本（与 `CMakeLists.txt` 中的最低版本要求一致）
- Ninja
- 支持 C++11 的编译器
- OpenGL 开发库
- Windows MSVC 构建需要 Visual Studio 2022 的 C++ 工具链。`make.bat` 默认从 Visual Studio 2022 Community 的安装路径加载 x64 环境。

预编译库需要与操作系统、编译器和目标架构匹配。MinGW 配置引用 `lib/mingw/libfreeimage.a`，但仓库当前没有提供该文件，因此该配置需要先补齐 FreeImage 静态库才能完成链接。Windows MSVC 运行时所需 DLL 位于 `bin/`。

## Windows 构建与运行

在项目根目录运行：

```bat
.\make.bat
```

脚本会删除现有 `build/`，加载 MSVC x64 环境，以 Ninja 配置 Debug 构建，构建后启动 `bin\MyGame2.exe`。请注意，运行示例会打开窗口，需手动关闭窗口结束程序。

也可以在 Visual Studio Developer Command Prompt 中分步执行：

```bat
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build
.\bin\MyGame2.exe
```

构建 Release 版本时，将配置命令中的 `Debug` 改为 `Release`。项目将可执行文件输出到根目录的 `bin/`。

如果要生成 Visual Studio 解决方案，请使用独立的构建目录：

```bat
cmake -S . -B build-vs -G "Visual Studio 17 2022" -A x64
cmake --build build-vs --config Debug
```

## VS Code

`.vscode/settings.json` 将 clangd 的编译数据库路径设置为 `build/compile_commands.json`。此文件由 Ninja 等支持 `CMAKE_EXPORT_COMPILE_COMMANDS` 的生成器在 CMake 配置时生成。修改源文件清单或构建配置后，请重新运行 CMake 配置，以便 clangd 使用最新编译选项。

## 目录结构

```text
MyGame2/
├── .vscode/settings.json       # clangd 工作区设置
├── bin/                        # 运行时 DLL 与示例资源
│   ├── FreeImage.dll
│   ├── glfw3.dll
│   └── media/
│       ├── image/demo.jpg
│       ├── object/triangle.txt
│       └── shader/{vertex,fragment}.shader
├── include/GLFW/               # GLFW 头文件
├── lib/                        # Apple、MinGW、MSVC 预编译依赖
├── src/main.cpp                # GLFW 窗口示例入口
├── CMakeLists.txt              # CMake 构建配置
└── make.bat                    # Windows MSVC + Ninja 构建与运行脚本
```

## 许可证

项目许可证见 [LICENSE](LICENSE)。
