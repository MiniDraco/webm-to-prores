# WebM → ProRes 4444 MOV converter

Wrapper around ffmpeg that turns the engine's recorded `.webm` clips into
ProRes 4444 `.mov` files **with alpha intact**, ready to drag straight into
After Effects (imports natively — no plugin).

The engine's WebM output is untouched. This is a separate, one-and-done step.

## One-time setup: install ffmpeg

Check first:

```
ffmpeg -version
```

If it prints version info, skip ahead. If "command not found":

- **Windows:** `winget install ffmpeg`
  (or download `ffmpeg-release-essentials.zip` from
  https://www.gyan.dev/ffmpeg/builds/ → extract → add the `bin` folder to PATH)
- **Mac:** `brew install ffmpeg`
- **Linux:** `sudo apt install ffmpeg`

## Usage

1. Record clips in the engine (Transparent BG **ON** for alpha).
2. Copy the script you need into the folder holding the `.webm` clips.
3. Run it:
   - **Windows:** double-click `convert_all.bat`
   - **Mac/Linux:** `chmod +x convert_all.sh` then `./convert_all.sh`
4. Each `clip.webm` becomes `clip.mov` in the same folder.
5. In AE: File → Import → select the `.mov` → drop into a comp.

## Which script?

| Script | Use when | Codec |
|---|---|---|
| `convert_all.bat` / `convert_all.sh` | Transparent BG was **ON** (you need alpha) | ProRes 4444, `yuva444p10le` |
| `convert_all_opaque.bat` | Transparent BG was **OFF** | ProRes 422 HQ, `yuv422p10le` (smaller) |

## The command, explained

```
ffmpeg -y -i input.webm -c:v prores_ks -profile:v 4444 -pix_fmt yuva444p10le output.mov
```

- `-y` → auto-overwrite an existing `.mov` so re-runs don't prompt
- `-c:v prores_ks` → ProRes via the Kostya encoder
- `-profile:v 4444` → the 4444 variant (has alpha; 422 does not)
- `-pix_fmt yuva444p10le` → 10-bit YUV **with alpha plane** (the `a` is the critical bit)

## Troubleshooting

- **Black background instead of transparent in AE** → the source WebM has no
  alpha. Re-record with Transparent BG ON (the engine auto-switches to VP8 then).
- **`Pixel format yuva444p10le is not supported`** → your ffmpeg build lacks
  ProRes support. Reinstall from the gyan.dev essentials build (Windows) or
  `brew reinstall ffmpeg` (Mac).
- **MOV imports but plays opaque** → in AE, right-click the file → Interpret
  Footage → Main → Alpha → Premultiplied (matting color black). Fixes it ~99%.

## A note on size

ProRes 4444 is an intermediate codec — expect files **5–15× larger** than the
source WebM. That's normal and the point: it's lossless-feeling, edit-friendly
footage for AE, not a delivery format.
