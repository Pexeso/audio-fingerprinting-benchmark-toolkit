#!/bin/bash

# Copyright (c) 2023 Pexeso Inc.
#
# This code is licensed under the MIT license
# found in the LICENSE file in the root directory of this source tree.

set -eu

SCRIPTS=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

# Generate Audio Benchmark
# @param name name of the Audio Benchmark
# @param size size of the Audio Benchmark (number of query chunks)
# @param seed random seed for the generator
generate_audio_benchmark () {
    name="$1"
    diff="$2"
    size="$3"
    seed="$4"

    # query audios
    $SCRIPTS/generate_query_audios.py --annotation-file "$name/annotations.csv" --query-dir "$name/queries" --difficulty "$diff" --num-queries "$size" --seed "$seed" --tmp-dir /dev/shm/tmp.$name fma_tracks.csv

    # reference audios
    $SCRIPTS/symlink_reference_audios.py --annotation-file "$name/annotations.csv" --reference-dir "$name/references" fma_tracks.csv

    # metadata
    ln -sfn ../fma_tracks.csv "$name"

    # archive
    7za a "$name.zip" "$name"
}

generate_audio_benchmark pexafb_easy_small_v2    easy     100 120261127
generate_audio_benchmark pexafb_easy_medium_v2   easy    1000 220261127
generate_audio_benchmark pexafb_easy_large_v2    easy   20000 320261127
generate_audio_benchmark pexafb_medium_small_v2  medium   100 420261127
generate_audio_benchmark pexafb_medium_medium_v2 medium  1000 520261127
generate_audio_benchmark pexafb_medium_large_v2  medium 20000 620261127
generate_audio_benchmark pexafb_hard_small_v2    hard     100 720261127
generate_audio_benchmark pexafb_hard_medium_v2   hard    1000 820261127
generate_audio_benchmark pexafb_hard_large_v2    hard   20000 920261127
