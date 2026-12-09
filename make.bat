if exist build rmdir /s /q build

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"

SET SOURCE_DIR=.
REM SET GENERATOR=Visual Studio 17 2022
SET GENERATOR=Ninja

cmake -S %SOURCE_DIR% -B build -G "%GENERATOR%" -DCMAKE_BUILD_TYPE=Debug
cmake --build build

bin\MyGame2.exe