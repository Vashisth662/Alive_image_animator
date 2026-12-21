# Alive Image Animator — Setup Guide

A lightweight procedural animation tool that makes still images feel alive.
Runs completely offline. No AI, no cloud. Pure C++17 + raylib.

---

## 1. Download raylib (one-time setup)

1. Go to https://github.com/raysan5/raylib/releases/latest
2. Download: **raylib-5.x_win64_msvc16.zip** (or the latest MSVC build)
3. Extract it and copy the files like this:

```
AliveImageAnimator/
  deps/
    raylib/
      include/
        raylib.h
        raymath.h
        rlgl.h
      lib/
        x64/
          raylib.lib
```

---

## 2. Download raygui (single-header UI)

1. Go to https://github.com/raysan5/raygui/releases/latest
2. Download **raygui.h** (single header)
3. Place it in:

```
AliveImageAnimator/
  include/
    raygui.h     ← here
```

---

## 3. Download stb_image_write (single-header PNG writer)

1. Go to https://github.com/nothings/stb
2. Download **stb_image_write.h**
3. Place it in:

```
AliveImageAnimator/
  include/
    stb_image_write.h   ← here
```

---

## 4. Open and Build

1. Open `AliveImageAnimator.sln` in **Visual Studio 2022**
2. Select **Release | x64** (or Debug for development)
3. Press **Ctrl+Shift+B** to build
4. The executable is at: `bin/Release/AliveImageAnimator.exe`

---

## 5. (Optional) FFmpeg for video export

For MP4 and GIF export, place `ffmpeg.exe` next to the built .exe:

```
bin/Release/
  AliveImageAnimator.exe
  ffmpeg.exe          ← optional: enables MP4 and GIF export
```

Download FFmpeg from https://ffmpeg.org/download.html → Windows builds.

Without FFmpeg, export still works as a **PNG sequence**.

---

## Usage

| Action              | How                                      |
|---------------------|------------------------------------------|
| Open image          | Drag & drop PNG/JPG onto the window, or press **O** |
| Play animation      | Press **Space** or click **Play**        |
| Pause               | Press **Space** while playing            |
| Stop & reset        | Press **R** or click **Stop**            |
| Scrub timeline      | Click anywhere on the timeline bar      |
| Export              | Click **Export** button in toolbar      |

---

## Animations explained

| Effect      | What it does                                      |
|-------------|---------------------------------------------------|
| Eye Blink   | Random blink overlay in the upper face region every 3–8 s |
| Breathing   | Subtle vertical scale + offset simulating chest movement |
| Hair Wind   | Per-scanline horizontal warp in the top 30% of the image |
| Clothes     | Gentle wave in the middle region of the image     |
| Body Sway   | Whole-image slow rotation + lateral drift         |
| Zoom        | Slow sine-wave zoom in/out                        |
| Pan         | Gentle cinematic horizontal + vertical drift      |
| Shake       | High-frequency micro-jitter                       |
| Dust        | Floating upward dust particles                    |
| Smoke       | Rising translucent smoke from the bottom          |
| Rain        | Diagonal falling rain drops                       |
| Snow        | Drifting snowflakes                               |
| Glow        | Soft additive bloom around the face area          |
| Fog         | Bottom-up gradient fog                            |
| Flicker     | Whole-screen brightness micro-variations          |
| Lens Flare  | Slow-moving light flare with ghost reflections    |
| Wind Lines  | Scrolling diagonal speed lines                    |

---

## Folder structure

```
AliveImageAnimator/
├── AliveImageAnimator.sln      Visual Studio solution
├── AliveImageAnimator.vcxproj  Project file
├── README.md                   This file
├── src/
│   ├── main.cpp
│   ├── MainWindow.cpp          UI + main loop
│   ├── ImageLoader.cpp
│   ├── CameraAnimator.cpp
│   ├── BlinkAnimator.cpp
│   ├── BreathingAnimator.cpp
│   ├── HairAnimator.cpp
│   ├── ParticleSystem.cpp
│   ├── LightingEffects.cpp
│   └── VideoExporter.cpp
├── include/
│   ├── AnimationState.h        Shared settings struct
│   ├── MainWindow.h
│   ├── ImageLoader.h
│   ├── CameraAnimator.h
│   ├── BlinkAnimator.h
│   ├── BreathingAnimator.h
│   ├── HairAnimator.h
│   ├── ParticleSystem.h
│   ├── LightingEffects.h
│   ├── VideoExporter.h
│   ├── raygui.h                ← you add this
│   └── stb_image_write.h       ← you add this
└── deps/
    └── raylib/                 ← you add this
        ├── include/
        └── lib/x64/
```
