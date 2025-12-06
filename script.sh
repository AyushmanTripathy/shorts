#!/bin/sh

printf "Video URL> "
read video_url

printf "Audio URL> "
read audio_url

printf "Name> "
read title

rm video*
rm audio*
rm final*

echo "Downloading Video"
yt-dlp "$video_url" -f bv -o 'video.%(ext)s'

echo "Downloding Audio"
yt-dlp "$audio_url" -f wa -o 'audio.%(ext)s'

echo "Merging Both"
ffmpeg -i video* -i audio* -shortest final.mp4

echo "Uploading to youtube"
cd uploader

source env/bin/activate
python3 upload_video.py --file="../final.mp4" --title="$title" --description="$title" --keywords="" --privacyStatus="public"
deactivate

cd ..

echo "Done"
