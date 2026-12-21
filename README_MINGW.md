# Alive Image Animator — VS Code + MinGW Setup Guide

No Visual Studio needed. Just VS Code + MinGW + CMake.

---

## Step 1 — Install MinGW-w64 (the C++ compiler)

1. Go to: https://github.com/niXman/mingw-builds-binaries/releases/latest
2. Download this file:
   ```
   x86_64-14.x.x-release-win32-seh-msvcrt-rt_v12-rev0.7z
   ```
   (pick the latest x86_64 win32 seh version)

3. Extract it using 7-Zip (https://www.7-zip.org if you dont have it)
4. You get a folder called `mingw64`
5. Move the entire `mingw64` folder to `C:\mingw64`
6. Now add it to PATH:
   - Press `Windows + S` → search "Environment Variables"
   - Click "Edit the system environment variables"
   - Click "Environment Variables"
   - Under "System variables" find "Path" → click Edit
   - Click "New" → type `C:\mingw64\bin`
   - Click OK on everything

7. Test it — open Command Prompt and type:
   ```
   g++ --version
   ```
   You should see a version number.

---

## Step 2 — Install CMake

1. Go to: https://cmake.org/download/
2. Download the Windows installer (.msi file)
3. During install, select "Add CMake to the system PATH for all users"
4. Test it — open Command Prompt and type:
   ```
   cmake --version
   ```

---

## Step 3 — Install VS Code extensions

1. Open VS Code
2. Press `Ctrl+Shift+X` to open Extensions
3. Install these two:
   - **C/C++** (by Microsoft)
   - **CMake Tools** (by Microsoft)

---

## Step 4 — Get raylib for MinGW

1. Go to: https://github.com/raysan5/raylib/releases/latest
2. Download: `raylib-5.x_win64_mingw-w64.zip`
   (make sure it says mingw, NOT msvc)
3. Extract it
4. Copy files into your project:

```
AliveImageAnimator/
  deps/
    raylib/
      include/
        raylib.h      ← paste here
        raymath.h     ← paste here
        rlgl.h        ← paste here
      lib/
        libraylib.a   ← paste here (note: libraylib.a not raylib.lib)
```

---

## Step 5 — Get raygui.h and stb_image_write.h

Same as before:
- raygui.h → from https://github.com/raysan5/raygui/releases → put in `include/`
- stb_image_write.h → from https://raw.githubusercontent.com/nothings/stb/master/stb_image_write.h → put in `include/`

---

## Step 6 — Build

Double-click `build.bat` in the project folder.

If everything is set up correctly you will see:
```
SUCCESS! AliveImageAnimator.exe is ready.
```

The exe appears in the project root folder. Double-click it to run.

---

## Step 7 — (Optional) FFmpeg for MP4/GIF export

1. Go to: https://www.gyan.dev/ffmpeg/builds/
2. Download `ffmpeg-release-essentials.zip`
3. Extract → open the `bin` folder → copy `ffmpeg.exe`
4. Paste `ffmpeg.exe` next to `AliveImageAnimator.exe`

---

## Folder structure when ready

```
AliveImageAnimator/
  deps/
    raylib/
      include/
        raylib.h
        raymath.h
        rlgl.h
      lib/
        libraylib.a        ← MinGW version (.a not .lib)
  include/
    raygui.h               ← you added this
    stb_image_write.h      ← you added this
    AnimationState.h       (already there)
    ... other headers      (already there)
  src/
    ... all .cpp files     (already there)
  build.bat                ← double-click this to build
  CMakeLists.txt
  AliveImageAnimator.sln   (for Visual Studio if needed later)
```

---

## Troubleshooting

| Error | Fix |
|-------|-----|
| `g++ not found` | MinGW not on PATH — redo Step 1 |
| `cmake not found` | CMake not on PATH — redo Step 2 |
| `cannot find raylib.h` | Check deps/raylib/include/ has the files |
| `cannot find libraylib.a` | Make sure you downloaded the MinGW version of raylib (not MSVC) |
| `undefined reference to WinMain` | Normal with some MinGW versions — build.bat handles this |
