#!/usr/bin/bash

sudo apt install -y python3-flask syncthing samba

mkdir -p ~/.local/bin/
curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o ~/.local/bin/yt-dlp
chmod a+rx ~/.local/bin/yt-dlp  # Make executable
sudo apt-get install -y ffmpeg

