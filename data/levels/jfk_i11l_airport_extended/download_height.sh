#!/bin/bash -eu
cd "$(dirname "${BASH_SOURCE[0]}")"

# google: world height map
#   https://terrain.party/
#   https://tangrams.github.io/heightmapper

# curl -o terrain-nyc.zip http://terrain.party/api/export?box=-74.0231000,40.7030000,-73.9911000,40.7180000

# curl -o gh2.xml https://overpass-api.de/api/map?bbox=12.594,47.069,12.985,47.379

# Mlib/geography/meters_aabb_to_lat_lon.py --center_lat 40.64202405 --center_lon " -73.7858105" --radius 200000
$MLIB_BIN/download_heightmap \
    --zoom 6 \
    --min_lat 38.84271726642651 \
    --min_lon -76.15572672598395 \
    --max_lat 42.44000369010143 \
    --max_lon -71.41493089632539 \
    --tile_pixels 512 \
    --result_width 1024 \
    --result_height 1024 \
    --out_png heightmap.png
