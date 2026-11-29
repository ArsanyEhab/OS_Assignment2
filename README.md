# CSE233 Lab 5: Process Management

![License: MIT](https://img.shields.io/badge/license-MIT-green)

## Description

My solutions for Lab 5 of the Operating Systems course (CSE233) at Alamein International University. It covers creating processes with `fork()`, controlling background jobs with `kill`, and what the linker and loader do.

| Exercise | Topic | File |
|---|---|---|
| 1 | Creating a process with `fork()` | `process_creation.c` |
| 2-4 | Background jobs, `kill`, `kill -STOP` / `kill -CONT` | `exercises_2_4.sh` |
| 5 | Role of the linker | `file1.c`, `file2.c` |
| 6 | Role of the loader (`ldd`) | `simple_program.c` |

My written answers are in `answers.txt`.

## Visuals

Screenshots of each exercise compiling and running are in the `screenshots/` folder.

## Installation

You need a Linux machine with `gcc` and `make`.

```bash
sudo apt install gcc make
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
make
```

## Usage

```bash
make              # build everything
make run          # run the C programs
make run-shell    # run the shell exercises (2-4)
make ldd          # list the shared libraries of simple_program
make clean        # delete the executables
```

The PIDs change on every run, and the parent and child lines of the `fork()` example can print in either order.

## Support

If something doesn't work, open an issue in this repository.

## Roadmap

Nothing planned. This is a lab assignment.

## Contributing

This is a coursework repository, so I'm not accepting contributions.

## Authors and acknowledgment

Written by Arsany Ehab for CSE233 Operating Systems, Alamein International University. Based on the Lab 5 handout.

## License

Released under the [MIT License](LICENSE).

## Project status

Completed.
