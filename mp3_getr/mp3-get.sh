#!/bin/bash

# Script: mp3-get
# Description: Download audio from YouTube and convert to high-quality MP3

# Function to clean and normalize YouTube URL
clean_youtube_url() {
    local url="$1"
    
    # Handle music.youtube.com URLs - extract just the v= parameter
    if [[ "$url" == *"music.youtube.com"* ]]; then
        # Extract just the v= parameter and remove everything else
        if [[ "$url" =~ v=([^&]+) ]]; then
            url="https://www.youtube.com/watch?v=${BASH_REMATCH[1]}"
        fi
    fi
    
    echo "$url"
}

# Check if URL is provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <youtube_url>"
    echo "Example: $0 https://www.youtube.com/watch?v=example"
    echo "Example: $0 https://music.youtube.com/watch?v=example"
    exit 1
fi

# Check if yt-dlp is installed
if ! command -v yt-dlp &> /dev/null; then
    echo "Error: yt-dlp is not installed. Please install it first."
    echo "Install with: pip install yt-dlp"
    exit 1
fi

# Clean and normalize the URL
ORIGINAL_URL="$1"
CLEANED_URL=$(clean_youtube_url "$ORIGINAL_URL")

echo "Original URL: $ORIGINAL_URL"
echo "Processing: $CLEANED_URL"
echo "Converting to MP3 (320kbps)..."

# Download and convert using yt-dlp
yt-dlp -x \
    --audio-format mp3 \
    --audio-quality 320K \
    --embed-thumbnail \
    --add-metadata \
    --output "%(title)s.%(ext)s" \
    "$CLEANED_URL"

# Check if download was successful
if [ $? -eq 0 ]; then
    echo "Download completed successfully!"
else
    echo "Download failed. Please check the URL and try again."
    exit 1
fi
