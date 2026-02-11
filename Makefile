CXX = g++
CXXFLAGS = -std=c++11 -Wall

# Default target — run the algorithm and create the plot
all: output.txt plot

# Always (re)run the algorithm to ensure output.txt is up-to-date
output.txt: voronoi input.txt
	./voronoi < input.txt > output.txt

# Convenience target: run the algorithm and discard stdout (legacy behavior)
generate_output: voronoi input.txt
	./voronoi < input.txt > /dev/null

plot: output.txt
	@which python3 >/dev/null || { echo "Error: python3 not found."; exit 1; }
	python3 plot.py input.txt output.txt

random: generate_random generate_output plot

generate_random:
	@echo "Enter the number of random points to generate: "; \
	read num_points; \
	python3 generate_random_points.py $$num_points > input.txt

# Debug build with logging enabled
debug: voronoi.cpp
	$(CXX) $(CXXFLAGS) -O0 -g -DVORONOI_DEBUG_LOG -o voronoi voronoi.cpp

# Release build with optimizations
release: voronoi.cpp
	$(CXX) $(CXXFLAGS) -O3 -DNDEBUG -flto -march=native -pipe -o voronoi voronoi.cpp

# Regular build (balanced)
voronoi: voronoi.cpp
	$(CXX) $(CXXFLAGS) -O2 -o voronoi voronoi.cpp

clean:
	rm -f voronoi output.txt log.txt

.PHONY: all clean plot random debug release generate_output generate_random