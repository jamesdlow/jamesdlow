#!/bin/sh
filename="${1%.*}"
extension="${filename##*.}"
output=icon-

sizes=(16 32 48 64 96 128 256 512)
for size in ${sizes[@]}
do
	cp $1 "$output""$size".png
	sips -s format png -Z $size "$output""$size".png
	#cp $1 "$output"-"$size"@2x.png
	#sips -s format png -Z `expr $size \\* 2` "$output"-"$size"@2x.png
done

#cp $1 iTunesArtwork
#sips -s format png -Z 512 iTunesArtwork
#cp $1 iTunesArtwork@2x