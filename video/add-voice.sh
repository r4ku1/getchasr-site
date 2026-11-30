#!/bin/sh
# Usage: sh add-voice.sh my-voiceover.m4a   (record on your phone, any format)
# Cleans the voice, ducks the music under it, keeps the video untouched.
ffmpeg -y -i chasr-voice.mp4 -i "$1" -filter_complex \
"[1:a]highpass=f=80,afftdn,loudnorm=I=-16:TP=-1.5,apad[vo];[0:a]volume=0.9[mus];[mus][vo]sidechaincompress=threshold=0.05:ratio=8:attack=20:release=300[duck];[duck][vo]amix=inputs=2:duration=first:normalize=0[a]" \
-map 0:v -map "[a]" -c:v copy -c:a aac -b:a 192k -movflags +faststart chasr-voice-final.mp4
