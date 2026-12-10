# Rust toolchain version history

Each row pairs a RustToolChain.jl package version from `Project.toml` with
the Rust distributions recorded in `Artifacts.toml` at the same Git revision.
Use the table to check the package-managed version for a host platform.
If the requested executable is on `PATH`, its version depends on that local installation.

| RustToolChain.jl version | Main Rust distribution | Windows i686 | Additional artifact entries |
| --- | --- | --- | --- |
| [0.1.14 (main snapshot)](https://github.com/AtelierArith/RustToolChain.jl/blob/cee8b077b8f1503612193e3365edb97eaad5dfab/Artifacts.toml) | 1.100.1 | 1.99.1 | 1.91.0 |
| [0.1.13](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.13/Artifacts.toml) | 1.100.0 | 1.99.1 | 1.91.0 |
| [0.1.12](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.12/Artifacts.toml) | 1.99.1 | 1.99.1 | 1.91.0 |
| [0.1.11](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.11/Artifacts.toml) | 1.98.1 | 1.98.1 | 1.91.0 |
| [0.1.10](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.10/Artifacts.toml) | 1.98.0 | 1.98.0 | 1.91.0 |
| [0.1.9](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.9/Artifacts.toml) | 1.97.1 | 1.97.1 | 1.91.0 |
| [0.1.8](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.8/Artifacts.toml) | 1.96.1 | 1.96.1 | 1.91.0 |
| [0.1.7](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.7/Artifacts.toml) | 1.95.0 | 1.95.0 | 1.91.0 |
| [0.1.6](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.6/Artifacts.toml) | 1.95.0 | 1.95.0 | 1.91.0 |
| [0.1.5](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.5/Artifacts.toml) | 1.95.0 | 1.95.0 | 1.91.0 |
| [0.1.4](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.4/Artifacts.toml) | 1.94.1 | 1.94.1 | 1.91.0 |
| [0.1.3](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.3/Artifacts.toml) | 1.94.0 | 1.94.0 | 1.91.0 |
| [0.1.2](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.2/Artifacts.toml) | 1.93.0 | 1.93.0 | 1.91.0 |
| [0.1.1](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.1/Artifacts.toml) | 1.92.0 | 1.92.0 | 1.91.0 |
| [0.1.0](https://github.com/AtelierArith/RustToolChain.jl/blob/v0.1.0/Artifacts.toml) | 1.92.0 | 1.92.0 | 1.91.0 |

The main distribution column covers macOS (aarch64 and x86_64), Windows
x86_64, FreeBSD x86_64, and the Linux entries for x86_64 and aarch64 (glibc
and musl), i686 (glibc), ARMv6 and ARMv7 (glibc hard float), PowerPC64 LE
and RISC-V 64-bit. The Windows i686 column tracks its separate artifact entry.

The additional entries include Linux s390x and LoongArch64, NetBSD x86_64,
and a Windows aarch64 GNU/LLVM distribution, as well as historical Linux
entries declared with `libc = "gnu"` alongside `glibc` entries.
The table records the artifacts declared in Git. Platform selection and
successful installation depend on the host and the package version.
