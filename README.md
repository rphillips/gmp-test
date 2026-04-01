# gmp-test

A simple Go application that prints the number of CPUs available to the process, run under a user systemd unit that pins it to 2 CPUs.

## Quick Start

```bash
make test
```

This builds, installs, starts the service, and shows the journal output.

## Makefile Targets

| Target | Description |
|--------|-------------|
| `make build` | Compile the Go binary |
| `make install` | Build and install binary + unit file to user directories |
| `make start` | Install and start the service |
| `make test` | Start the service and show journal output |
| `make run` | Build and run locally without CPU pinning (for comparison) |
| `make clean` | Stop service, remove unit file and binary |

## Expected Output

With CPU pinning (`make test`):

```
GOMAXPROCS: 2
NumCPU: 2
```

Without CPU pinning (`make run`):

```
GOMAXPROCS: <full CPU count>
NumCPU: <full CPU count>
```

The `CPUAffinity=0 1` directive in the unit file restricts the process to CPUs 0 and 1 via the cgroup cpuset controller. Go's runtime detects the cgroup constraint and sets `GOMAXPROCS` and `NumCPU` accordingly.

## Cleanup

```bash
make clean
```
