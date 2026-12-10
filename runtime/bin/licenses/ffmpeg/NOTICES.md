# Native movie-audio dependency

Development dependency: FFmpeg, copyright the FFmpeg developers, from the
Windows x64 **LGPL shared** BtbN build. This is an audio codec library, not a
PSP CPU emulator. The game links avcodec, avutil and swresample DLLs in-process;
it does not launch ffmpeg.exe. Media Foundation remains the video decoder.

Pinned archive inspected on 2026-10-04:

- Build: `n8.1.3-14-g330caae0c1-20261003`
- Upstream commit prefix: `330caae0c1`
- GitHub asset: `608317808`, `ffmpeg-n8.1-latest-win64-lgpl-shared-8.1.zip`
- Archive SHA-256: `54f1f8cc5f6db333e8c34f19fb38dcc79d6427b38ecdd1a6dade1664be8018d5`
- Size: 80,983,366 bytes
- API: avcodec 62.28.103, avutil 60.26.103, swresample 6.3.103
- License supplied by this build: **LGPL version 3**. Its configuration enables
  version3 and shared linking, and does not enable GPL or nonfree components.

Sources/provenance:

- [FFmpeg](https://ffmpeg.org/)
- [Windows build project and recipes](https://github.com/BtbN/FFmpeg-Builds)
- [Pinned source revision](https://github.com/FFmpeg/FFmpeg/commit/330caae0c1)
- [OMA framing reference](https://github.com/FFmpeg/FFmpeg/blob/330caae0c1/libavformat/omadec.c)

`SETUP-NATIVE-AUDIO.ps1` retrieves that asset ID, verifies the archive checksum,
and extracts locally. It does not install software or alter global PATH. An
expired asset or different digest fails; it never silently selects a new build.
The verified archive, headers, libraries, documentation and supplied license
remain under `third_party/ffmpeg-8.1/`. Runtime DLLs and the supplied license are
copied beside test/game binaries. Keep this notice with those binaries.

This is NOT a redistributable release clearance. Before shipping, retain the
complete applicable license texts/notices and satisfy corresponding-source and
relink/replacement requirements for the exact binaries and included libraries;
review the bundled dependency recipes and game-derived files separately.
The full LGPL/GPL text set and corresponding-source package are not yet staged
as a release artifact. Do not claim this development output is release-ready.

Updating: explicitly choose and checksum a new shared SDK, retain its matching
headers/import libraries/DLLs, update this notice and the setup pin, and rerun
`VALIDATE-NATIVE-AUDIO.ps1 -AllMovies -Bridge` plus CTest. CMake's `VK_FFMPEG_DIR`
can select another SDK; update versioned DLL names in `cmake/NativeAudio.cmake`
when changing ABI majors. Do not mix headers and runtime DLL versions.

Validation limitation: the OMA/FFmpeg CLI comparison is an independent demux
and invocation path but uses the **same codec implementation** as the wrapper.
It checks framing, sample conversion and integration, not independent decoder
correctness or bit-exact matching to PSP hardware.
