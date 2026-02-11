#!/bin/bash
# Benchmark script for Voronoi algorithm
# This script creates random points and measures execution time

set -e

echo "Voronoi Algorithm Benchmark Script"
echo "=================================="
echo ""

# Check if input file is provided, otherwise generate random points
if [ "$1" != "" ]; then
    INPUT_FILE="$1"
    NUM_POINTS=$2
else
    NUM_POINTS=1000
    INPUT_FILE="input.txt"
    
    echo "Generating $NUM_POINTS random points..."
    python3 generate_random_points.py $NUM_POINTS > "$INPUT_FILE"
fi

# Build release version
echo ""
echo "Building release version..."
make clean > /dev/null 2>&1
make release > /dev/null 2>&1

# Benchmark using Python for portability
echo ""
echo "Running benchmark for input file: $INPUT_FILE"
echo "Number of points: $NUM_POINTS"
echo ""

# Run the algorithm and time it using Python (more portable than /usr/bin/time)
python3 -c "
import time
import subprocess
import sys

print('Running Voronoi algorithm...')
start = time.time()

result = subprocess.run(['./voronoi'], 
                       stdin=open('$INPUT_FILE', 'r'),
                       stdout=subprocess.DEVNULL,
                       stderr=subprocess.PIPE)

end = time.time()
elapsed = end - start

if result.returncode != 0:
    print(f'ERROR: Algorithm failed with return code {result.returncode}')
    print(result.stderr.decode())
    sys.exit(1)

print(f'Execution time: {elapsed:.4f} seconds')
print(f'Time per point: {elapsed / $NUM_POINTS * 1000:.4f} ms')
"

echo ""
echo "Benchmark complete!"
echo ""
echo "Output saved to: output.txt"
echo ""
echo "To generate a plot, run: make plot"