# cweather

A small desktop weather app written in C with GTK 4.

I started this project because I wanted to try building something in C. It is a
learning project first and a weather app second.

## Goals

I want to come away with a deeper understanding of:

- **C**: pointers, memory ownership, structs, and splitting code across files
- **GUI development**: widgets, signals and callbacks, and CSS styling in GTK 4
- **Network requests**: calling a weather API from C and handling the response
- **GNU Make**: variables, pattern rules, and automatic dependency tracking

## Status

Early in development. The app opens a window where you can type a city name, and
clicking the button prints that name to the terminal. It does not fetch any
weather data yet.

- [x] Open a GTK 4 window
- [x] Read the city name from the user
- [ ] Request weather data for that city
- [ ] Show the weather in the window
- [ ] Style the interface

## Requirements

- Clang
- GNU Make
- pkg-config
- GTK 4, including its development headers

On Arch-based distributions:

```sh
sudo pacman -S clang make pkgconf gtk4
```

## Build and run

```sh
git clone https://github.com/brettbeloin/cweather.git
cd cweather
make run
```

Run the app from the project root, because it loads `css/style.css` by relative
path.

| Command          | What it does                                               |
| ---------------- | ---------------------------------------------------------- |
| `make`           | Same as `make strict`                                      |
| `make strict`    | Builds with extra warnings and treats warnings as errors   |
| `make loose`     | Builds with fewer warnings, and they don't stop the build  |
| `make debug`     | Strict build that also checks for memory errors at runtime |
| `make run`       | Does a strict build if needed, then starts the app         |
| `make analyze`   | Looks for bugs with Clang's static analyzer                |
| `make clean`     | Removes the build output and `compile_flags.txt`           |

Targets can be combined: `make loose run`, `make debug run`, or
`make loose debug run`.

### Build modes

- **All builds** use C17, debug info (`-g`), `-Wall`, `-Wextra`, `-Wpedantic`,
  and `-Wshadow`.
- **Strict** adds `-Werror`, `-Wconversion`, `-Wmissing-prototypes`,
  `-Wformat=2`, `-Wconditional-uninitialized`, and `-Wcast-qual`.
- **Debug** adds AddressSanitizer and UndefinedBehaviorSanitizer, which report
  problems such as use-after-free and buffer overflows while the app runs.

Switching modes recompiles everything, so warnings from a loose build can't slip
past a later strict one.

Each build also generates `compile_flags.txt`, which gives clangd the same
compiler flags as the build, so editor diagnostics match.

## Project layout

```
css/style.css   Stylesheet loaded at startup
src/main.c      Application entry point and window setup
src/window.h    Struct for the window size and title
src/debug.h     Macro for printing errno messages
Makefile        Build rules
```
