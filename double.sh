#!/bin/sh

printf "Video URL> "
read video_url

printf "Audio URL> "
read audio_url

effect=$(ls effects | fzf)
echo "Selected effect> $effect"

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

if [ "$effect" = "none" ]
then
  echo "Skipping effect"
else
  echo "Adding effect $effect"
  cp final.mp4 copy.mp4

  if [ "$effect" = "pink_flowers_raining.gif" ]
  then
    ffmpeg -y -i copy.mp4 -stream_loop -1 -i "effects/$effect" -filter_complex "[1:v]scale=700:-1[gif];[0:v][gif]overlay=x=10:y=10:shortest=1[out]" -map "[out]" -map 0:a? final.mp4
  elif [ "$effect" = "fireworks.gif" ]
  then
    ffmpeg -y -i copy.mp4 -stream_loop -1 -i "effects/$effect" -filter_complex "[1:v]scale=700:-1[gif];[0:v][gif]overlay=x=10:y=280:shortest=1[out]" -map "[out]" -map 0:a? final.mp4
  else
    exit "Effect not found"
  fi
  rm copy.mp4
fi

echo "Uploading to youtube"
cd uploader

source env/bin/activate
python3 upload_video.py --file="../final.mp4" --title="$title" --description="$title" --keywords="" --privacyStatus="public"
deactivate

cd ..

echo "Done"

rm video*
rm audio*
rm final*

echo "Downloading Video"
yt-dlp "$audio_url" -f bv -o 'video.%(ext)s'

echo "Downloding Audio"
yt-dlp "$video_url" -f wa -o 'audio.%(ext)s'

echo "Merging Both"
ffmpeg -i video* -i audio* -shortest final.mp4

if [ "$effect" = "none" ]
then
  echo "Skipping effect"
else
  echo "Adding effect $effect"
  cp final.mp4 copy.mp4

  if [ "$effect" = "pink_flowers_raining.gif" ]
  then
    ffmpeg -y -i copy.mp4 -stream_loop -1 -i "effects/$effect" -filter_complex "[1:v]scale=700:-1[gif];[0:v][gif]overlay=x=10:y=10:shortest=1[out]" -map "[out]" -map 0:a? final.mp4
  elif [ "$effect" = "fireworks.gif" ]
  then
    ffmpeg -y -i copy.mp4 -stream_loop -1 -i "effects/$effect" -filter_complex "[1:v]scale=700:-1[gif];[0:v][gif]overlay=x=10:y=280:shortest=1[out]" -map "[out]" -map 0:a? final.mp4
  else
    exit "Effect not found"
  fi
  rm copy.mp4
fi

echo "Uploading to youtube"
cd uploader

source env/bin/activate
python3 upload_video.py --file="../final.mp4" --title="$title" --description="$title" --keywords="" --privacyStatus="public"
deactivate

cd ..

echo "Done"
