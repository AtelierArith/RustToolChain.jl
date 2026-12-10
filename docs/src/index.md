# RustToolChain.jl

RustToolChain.jl lets Julia programs invoke Cargo and the Rust compiler.
It can install a Rust toolchain on first use when the requested executable is
missing from `PATH`.

## Install

In the Julia REPL, install the package into your active environment:

```julia
using Pkg
Pkg.add("RustToolChain")
```

## Run a Cargo project

Use [`cargo()`](@ref cargo) to build and run a project. Set the command's
working directory to the folder containing `Cargo.toml`:

```julia
using RustToolChain: cargo

project_dir = "/path/to/rust/project"
run(Cmd(`$(cargo()) build`; dir=project_dir))
run(Cmd(`$(cargo()) run`; dir=project_dir))
```

Use [`rustc()`](@ref rustc) to invoke the compiler directly. The following
checks that Julia can run the selected compiler:

```jldoctest; setup = :(using RustToolChain: rustc)
julia> startswith(readchomp(`$(rustc()) --version`), "rustc ")
true
```

## Toolchain selection

`cargo()` and `rustc()` each look up their executable on `PATH`. When a
lookup fails, the package installs and reuses the Rust version recorded in
`Artifacts.toml`. On Unix-like platforms, the fallback uses Julia's Artifacts
system. See the [Rust toolchain version history](@ref) for the versions
recorded in each release. On Windows, it uses rustup with package-local `RUSTUP_HOME` and
`CARGO_HOME` directories under Julia's scratch space.

## Windows prerequisites

For the package-managed Windows MSVC toolchain, install Visual Studio Build
Tools with the **Desktop development with C++** workload. It provides the
MSVC linker and Windows SDK needed to build Rust executables. See the
[Rust installation guide](https://rust-lang.github.io/rustup/installation/windows-msvc.html)
for setup instructions.
