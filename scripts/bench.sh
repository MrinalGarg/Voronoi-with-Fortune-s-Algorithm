#!/usr/bin/env bash
# Benchmark script for Voronoi algorithm (portable: Linux/macOS)
set -euo pipefail

usage() {
  echo "Usage: $0 [INPUT] [NUM_POINTS]"
  echo "  INPUT      Input file path (default: input.txt)"
  echo "  NUM_POINTS Number of points (only used for display; optional, default: auto)"
  echo "Example:"
  echo "  $0"
  echo "  $0 /path/to/input.txt 10000"
  exit 1
}

INPUT="${1:-input.txt}"
NUM_POINTS="${2:-}"

if [[ ! -f "$INPUT" ]]; then
  echo "Error: input file '$INPUT' not found."
  usage
fi

echo "Voronoi Algorithm Benchmark"
echo "============================"
echo "Input file: $INPUT"
if [[ -n "$NUM_POINTS" ]]; then
  echo "Number of points: $NUM_POINTS"
else
  echo "Number of points: (read from input)"
fi

BUILD_DIR="$(realpath "$(dirname "$0")/..")"
BIN="$BUILD_DIR/voronoi"

# Build release version
echo ""
echo "Building release version"
cd "$BUILD_DIR"
make clean >/dev/null 2>&1
make release >/dev/null 2>&1

# Run and time (portable for Linux/macOS)
echo ""
echo "Running benchmark for input: $INPUT"
echo ""
TIME_FORMAT="Execution time: %E"
if command -v gtime >/dev/null 2>&1; then
  # GNU time (macOS via brew)
  gtime -f "$TIME_FORMAT" "$BIN" < "$INPUT" > /dev/null 2>&1
else
  # Built-in time (Linux)
  time ("$BIN" < "$INPUT" > /dev/null 2>&1)
fi

echo ""
echo "Benchmark complete."
echo "Output written to: $BUILD_DIR/output.txt"
echo ""