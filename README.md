# yt-mp4

Two small zsh scripts for getting videos into a format that just plays everywhere on a Mac (QuickTime, iPhone, iMovie, Keynote):

- **`yt-mp4`** downloads a YouTube video as a single `.mp4` with H.264 video and AAC audio, plus embedded title and thumbnail. It's a thin, opinionated wrapper around [yt-dlp](https://github.com/yt-dlp/yt-dlp).
- **`to-hevc`** re-encodes a video to HEVC (H.265) with the Mac's hardware encoder, at the same resolution and frame rate, usually a fraction of the size. It shows a progress bar with an ETA.

## Requirements

- macOS (`to-hevc` uses Apple's VideoToolbox encoder).
- [ffmpeg](https://ffmpeg.org): `brew install ffmpeg`
- [yt-dlp](https://github.com/yt-dlp/yt-dlp): `brew install yt-dlp`, **or** run `./setup.sh` to install a private copy in `.venv` next to the scripts (that copy is used first if present).
- [Node.js](https://nodejs.org) (recommended): yt-dlp needs a JavaScript runtime for YouTube, and the script uses Node when it finds it.

```bash
git clone https://github.com/antonio-padalino/yt-mp4.git
cd yt-mp4
./setup.sh      # optional, see above
ln -s "$PWD/yt-mp4" "$PWD/to-hevc" ~/.local/bin/   # or any folder on your PATH
```

## yt-mp4

```bash
yt-mp4 <url> [more urls…] [-o DIR] [-q MAX_HEIGHT]
```

| Option | Default | |
|---|---|---|
| `-o DIR` | `~/Downloads` | Output folder |
| `-q HEIGHT` | best available | Cap the resolution, e.g. `1080` or `720` |
| `--update` | | Update the bundled yt-dlp from `setup.sh` |

It prefers streams that are already H.264/AAC, so most downloads are a fast remux with no re-encoding. When a video only exists in other codecs (often above 1080p), it falls back to the best available and remuxes to `.mp4`. Files are named `Title [video-id].mp4`. Playlists are ignored: a link with `&list=` downloads just that one video.

## to-hevc

```bash
to-hevc <input> [bitrate]
```

Writes `<input name> [HEVC].mp4` next to the original, copying audio, metadata and the thumbnail. The default bitrate is `1500k`, fine for 1080p talks and screen recordings; raise it (`4000k`, `8000k`) for detailed or 4K footage. The original file is never touched.

```bash
to-hevc "Some talk [abc123].mp4"
to-hevc holiday.mov 6000k
```

## A note on use

Download only videos you have the right to keep, and respect YouTube's terms and the creators' wishes.

## License

[MIT](LICENSE)
