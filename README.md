# Roaming Music Playlist

This repository holds your ultimate roaming music playlist. It's designed so you can maintain a list of your favorite songs and effortlessly sync high-quality MP3s across any of your devices.

## How it works

1. **`songs.txt`**: Add the URLs or search terms for your songs to this file. This is the only file you really need to keep updated!
2. **`sync.sh`**: Run this script to automatically download any missing songs from your list as high-quality MP3s (using `yt-dlp` and `ffmpeg`).

## Setup

First, make sure you have `yt-dlp` downloaded in this directory. If not, the sync script will try to help you out, or you can manually download it:

```bash
curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o yt-dlp
chmod +x yt-dlp
```

You also need `ffmpeg` installed on your system to convert the downloads into MP3.

## Usage

Whenever you add new songs to `songs.txt`, just run:
```bash
./sync.sh
```

## Roaming Tips
- **Git Syncing**: Keep this folder in a Git repo. When you're on a new laptop, just `git pull` and run `./sync.sh`.
- **Phone Access**: If you want this on your phone, you can either sync the MP3 folder to a cloud drive (like Google Drive/Dropbox) or plug it in and copy the `mp3s/` folder over.
