# dlvideo

Download videos from the internet and always end up with a **QuickTime- and X-friendly H.264 MP4**.

Thin wrapper around [yt-dlp](https://github.com/yt-dlp/yt-dlp) + [ffmpeg](https://ffmpeg.org/). Works with YouTube, Instagram, X/Twitter, TikTok, and hundreds of other sites supported by yt-dlp.

## Why

Many sites (especially Instagram) serve **VP9** or **AV1** video. Those play fine in browsers, but:

- **QuickTime** often plays audio only
- **X/Twitter** uploads can fail

`dlvideo` downloads with yt-dlp, checks the codec, and re-encodes to **H.264 + AAC** when needed.

## Requirements

- macOS or Linux
- [yt-dlp](https://github.com/yt-dlp/yt-dlp)
- [ffmpeg](https://ffmpeg.org/) (with `libx264`)
- bash
- python3 (only for `--duration` math)

### Install dependencies (macOS)

```bash
brew install yt-dlp ffmpeg
```

## Install

```bash
git clone https://github.com/devalopr/dlvideo.git
cd dlvideo
./install.sh
```

This installs `dlvideo` and `to-h264` into `~/bin` and ensures `~/bin` is on your PATH.

Or copy manually:

```bash
cp dlvideo to-h264 ~/bin/
chmod +x ~/bin/dlvideo ~/bin/to-h264
```

## Usage

```bash
dlvideo "https://www.instagram.com/reel/...."
dlvideo "https://x.com/user/status/123"
dlvideo "https://www.youtube.com/watch?v=...."
```

### Clip a portion of a long video

```bash
# From 1:30 to 2:45
dlvideo "URL" --start 1:30 --end 2:45

# From 90s, take 30 seconds
dlvideo "URL" --start 90 --duration 30

# From 10:00 to the end
dlvideo "URL" --start 10:00

# Raw yt-dlp section syntax
dlvideo "URL" --section "*10:00-12:00"
```

Times can be seconds (`90`), `m:ss` (`1:30`), or `h:mm:ss` (`1:02:03`).

### Fix an existing file

If you already downloaded something that only plays audio in QuickTime:

```bash
to-h264 ~/Downloads/some-vp9-file.mp4
# → ~/Downloads/some-vp9-file-h264.mp4
```

### Extra yt-dlp arguments

Anything after the URL is passed through:

```bash
dlvideo "URL" -f "bv*+ba/b"
```

## Options

| Option | Description |
|--------|-------------|
| `--start TIME` | Clip start |
| `--end TIME` | Clip end |
| `--duration TIME` | Clip length from `--start` |
| `--section SPEC` | Raw yt-dlp `--download-sections` value |
| `-h`, `--help` | Help |

## Environment variables

| Variable | Default | Description |
|----------|---------|-------------|
| `DLVIDEO_BROWSER` | `brave` | Browser for cookies (`brave`, `chrome`, `safari`, …) |
| `DLVIDEO_NO_COOKIES` | unset | Set to `1` to skip cookies |
| `DLVIDEO_COOKIES` | unset | Path to a Netscape cookies.txt file |
| `DLVIDEO_DIR` | `~/Downloads` | Output directory |

Examples:

```bash
DLVIDEO_NO_COOKIES=1 dlvideo "URL"
DLVIDEO_BROWSER=chrome dlvideo "URL"
DLVIDEO_DIR=~/Movies dlvideo "URL"
```

## Cookies & macOS privacy

Some sites (private Instagram, age-gated content) need browser cookies.

**macOS often blocks cookie access** unless your terminal has **Full Disk Access**:

1. **System Settings → Privacy & Security → Full Disk Access**
2. Enable **Terminal** (or iTerm / Warp / Ghostty)
3. Quit and reopen the terminal

If cookie reading fails, `dlvideo` automatically retries **without** cookies (enough for most public videos).

## How it works

```text
URL → yt-dlp (download) → probe codec
                          ├─ already H.264 → remux MP4
                          └─ VP9 / other   → ffmpeg libx264 → H.264 MP4
```

Output goes to `~/Downloads` (or `DLVIDEO_DIR`). Finder reveals the finished file on macOS.

## Companion script: `to-h264`

Re-encode any local video to compatible H.264 without downloading:

```bash
to-h264 video1.mp4 video2.webm
```

## License

MIT

## Credits

- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — downloading
- [ffmpeg](https://ffmpeg.org/) — encoding
