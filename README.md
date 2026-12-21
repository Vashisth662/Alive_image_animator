# Alive Image Animator

A Windows desktop app that adds subtle motion and atmosphere to a still image and exports the result as MP4, GIF or a PNG sequence. It runs offline and uses procedural effects, not AI.

Built with C++17, raylib, raygui, the Win32 API and FFmpeg.

<!-- Add a demo GIF here: ![Demo](docs/demo.gif) -->

## Features

- **Camera:** zoom, pan and shake
- **Motion:** breathing, body sway and a blink overlay (drawn at a fixed position, with no face detection)
- **Particles:** dust, smoke, rain and snow
- **Lighting:** glow, fog, flicker, lens flare and wind lines
- **Controls:** speed, intensity, duration, FPS (24/30/60) and a clickable timeline
- **Image loading:** drag and drop or file dialog, with fallbacks from stb_image to Windows Imaging Component to FFmpeg
- **Export:** MP4, GIF or PNG sequence

## Build (Windows, MinGW-w64)

Requirements: MinGW-w64 and CMake 3.16+ on your PATH.

```bat
cd AliveImageAnimator
build.bat
```

See `README_MINGW.md` for setup help.

For MP4 and GIF export, download [FFmpeg](https://ffmpeg.org/download.html) and put `ffmpeg.exe` next to the app, or add it to your PATH. PNG export works without it.

## Controls

| Key | Action |
|---|---|
| `O` | Open image |
| `Space` | Play / pause |
| `R` | Stop and reset |

## Project structure

| Path | Purpose |
|---|---|
| `src/MainWindow.cpp` | Main loop, UI and rendering |
| `src/*Animator.cpp` | Camera, breathing, blink and hair/sway logic |
| `src/ParticleSystem.cpp`, `src/LightingEffects.cpp` | Visual effects |
| `src/ImageLoader.cpp` | Image decoding |
| `src/VideoExporter.cpp` | Frame capture and encoding |
| `src/Win32Utils.cpp` | Windows calls, kept apart from raylib to avoid name clashes |

## Known limitations

- The Hair Wind and Clothes toggles have no visible effect yet: the displacement is calculated but not rendered.
- The window freezes during export.
- Export resolution follows the preview window size.
- Windows only.
