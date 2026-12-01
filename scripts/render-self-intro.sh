#!/bin/sh
set -eu

render_dir=$(mktemp -d)
trap 'rm -rf "$render_dir"' EXIT
cp self-intro.hyperframes.html "$render_dir/index.html"
mkdir "$render_dir/assets"
cp -R assets/tietou "$render_dir/assets/"
hyperframes render "$render_dir" --output "$render_dir/self-intro.mp4"

# A shared palette keeps the pencil tones consistent across all three scenes.
ffmpeg -hide_banner -loglevel error -i "$render_dir/self-intro.mp4" \
  -filter_complex 'fps=15,scale=960:540:flags=lanczos,split[frames][colors];[colors]palettegen[palette];[frames][palette]paletteuse=dither=none' \
  -loop 0 "$render_dir/self-intro.gif"

mv "$render_dir/self-intro.mp4" self-intro.mp4
mv "$render_dir/self-intro.gif" self-intro.gif
