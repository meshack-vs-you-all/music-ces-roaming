#!/bin/bash

# Make sure yt-dlp is available
if [ ! -f "./yt-dlp" ]; then
    echo "yt-dlp not found locally. Please run: curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o yt-dlp && chmod +x yt-dlp"
    exit 1
fi

# Create directory for MP3s if it doesn't exist
mkdir -p mp3s

# Archive file to keep track of what has already been downloaded
ARCHIVE="archive.txt"

echo "Syncing your roaming playlist..."

# Read through songs.txt and download each item
while IFS= read -r line; do
    # Skip empty lines and comments
    [ -z "$line" ] && continue
    [[ "$line" =~ ^#.*$ ]] && continue
    
    echo "Processing: $line"
    ./yt-dlp \
        --extract-audio \
        --audio-format mp3 \
        --audio-quality 0 \
        --embed-thumbnail \
        --embed-metadata \
        --download-archive "$ARCHIVE" \
        --output "mp3s/%(title)s.%(ext)s" \
        --no-overwrites \
        --continue \
        "$line"

done < songs.txt

# --- Finalize ---
echo "Playlist sync complete! All your high-quality MP3s are in the mp3s/ folder."
