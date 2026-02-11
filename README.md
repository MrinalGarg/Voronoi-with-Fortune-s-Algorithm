# Voronoi Diagram Computation with Fortune's Algorithm

Welcome to the Voronoi Diagram Computation project repository! This project implements Fortune's algorithm to compute Voronoi diagrams based on input points. The repository provides functionality to generate Voronoi diagrams, plot them, and generate random points for testing purposes.

## Introduction

Voronoi diagrams are essential in various fields, including computational geometry, geography, and computer graphics. This project presents an implementation of Fortune's algorithm, a popular method for computing Voronoi diagrams efficiently.
Here's a visual representation of the voronoi diagram for a set of 20 points.
![Animation](output.gif)

## Usage

To utilize the Voronoi diagram computation and visualization functionalities, follow these steps:

### Compilation

The project provides three build targets:

1. **Release Build (Recommended for Large Datasets)**:
   ```shell
   make release
   ```
   This builds with `-O3 -DNDEBUG -flto -march=native -pipe` for maximum performance on large datasets.

2. **Debug Build (with Logging)**:
   ```shell
   make debug
   ```
   This builds with `-DVORONOI_DEBUG_LOG` enabled to generate detailed execution logs. Note: This significantly slows down execution due to heavy I/O output.

3. **Standard Build**:
   ```shell
   make
   ```
   or
   ```shell
   make voronoi
   ```
   This builds with `-O2` for a balanced performance profile.

### Running the Algorithm

**Input Specification**: Prepare the input points in `input.txt`. First line contains number of points. Each following line should contain the x and y coordinates of a point separated by a space.

```bash
./voronoi < input.txt
```

This will generate the Voronoi diagram and store its edges in `output.txt`.

### Generate and Plot

To compile, run, and plot in one command:

```shell
make generate_output plot
```

This will generate an `output.png` representing the Voronoi diagram.

### Random Point Generation

Generate random points and automatically run the algorithm:

```bash
make random
```

Follow the prompts to specify the number of random points to generate. It then automatically runs the code and generates the plot.

## Performance Notes

This implementation has been optimized for large datasets:

- **Fast I/O**: Enabled by default using `ios::sync_with_stdio(false)` and `cin.tie(nullptr)`
- **Fixed Comparators**: Both the event queue (`EQcompare`) and beachline (`Tcompare`) comparators now provide strict weak ordering without mutating global state
- **Debug Logging**: Disabled by default for production builds. Use `make debug` to enable detailed logging for debugging purposes
- **Optimized Math Operations**: Cached breakpoint calculations to avoid redundant solver calls in hot paths

For best performance on large datasets (thousands of points), always use `make release`.

## Build Targets Reference

| Target | Description | Use Case |
|--------|-------------|----------|
| `make release` | Optimized build with O3, LTO, native optimizations | Large datasets, production use |
| `make debug` | Debug build with logging enabled | Development, debugging, visualization |
| `make` / `make voronoi` | Standard build with O2 | General use, testing |
| `make clean` | Remove build artifacts and output files | Clean workspace |

## Dependencies

The project relies on the following dependencies:

- C++ Compiler (e.g., g++) with C++11 support
- Python 3
- Matplotlib (for plotting, install via `pip install matplotlib`)

## Clean Up

To clean the workspace:

```bash
make clean
```

This removes the compiled binary, output files, and logs.