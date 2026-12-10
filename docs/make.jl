using RustToolChain
using Documenter

DocMeta.setdocmeta!(RustToolChain, :DocTestSetup, :(using RustToolChain); recursive=true)

makedocs(;
    modules=[RustToolChain],
    authors="Satoshi Terasaki",
    sitename="RustToolChain.jl",
    checkdocs=:exports,
    format=Documenter.HTML(;
        canonical="https://atelierarith.github.io/RustToolChain.jl",
        edit_link="main",
    ),
    pages=[
        "Home" => "index.md",
        "Rust toolchain version history" => "toolchain-versions.md",
        "API reference" => "api.md",
    ],
)

deploydocs(;
    repo="github.com/AtelierArith/RustToolChain.jl",
    devbranch="main",
)
