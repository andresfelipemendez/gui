@echo off
set SDL3_PATH=lib\SDL3-3.2.18
set SDL3_TTF_PATH=lib\SDL3_ttf-3.2.2
set SDL3_IMAGE_PATH=lib\SDL3_image-3.2.4
set ARCH=x64

cl.exe /nologo /std:c11 ^
    /I%SDL3_PATH%\include ^
    /I%SDL3_TTF_PATH%\include ^
    /I%SDL3_IMAGE_PATH%\include ^
    main.c ^
    /link ^
    /SUBSYSTEM:CONSOLE ^
    /LIBPATH:%SDL3_PATH%\lib\%ARCH% ^
    /LIBPATH:%SDL3_TTF_PATH%\lib\%ARCH% ^
    /LIBPATH:%SDL3_IMAGE_PATH%\lib\%ARCH% ^
    SDL3.lib ^
    SDL3_ttf.lib ^
    SDL3_image.lib ^
    kernel32.lib ^
    user32.lib ^
    gdi32.lib ^
    winmm.lib ^
    imm32.lib ^
    ole32.lib ^
    oleaut32.lib ^
    version.lib ^
    uuid.lib ^
    advapi32.lib ^
    setupapi.lib ^
    shell32.lib ^
    /OUT:clay_gui.exe

if %ERRORLEVEL% EQU 0 (
    echo Build successful: clay_gui.exe
) else (
    echo Build failed
)