---
name: releasing-rusttoolchain
description: Run the RustToolChain.jl patch release when the user asks 「リリース作業を進めて」 or requests a release for a Rust toolchain update PR. Merge the toolchain PR, bump the Julia package patch version, and register it in General via JuliaRegistrator.
---

# Release RustToolChain.jl

Apply this workflow in `AtelierArith/RustToolChain.jl` when the user requests a release. PR #57 is the pattern for a Rust toolchain update and PR #58 is the pattern for the accompanying package version bump.

1. Use the update PR the user supplied. If none was supplied, look for an open PR into `main` that updates the Rust distribution versions in `Artifacts.toml`, typically accompanied by the corresponding README update. If multiple PRs qualify, ask which release to process. Review the diff and identify the intended Rust version. Some targets can legitimately retain older Rust versions.
2. Wait for the update PR's required checks and any approvals enforced by GitHub. Merge it into `main` through the PR and verify the merge. When resuming a release, reuse the merged PR and its merge commit. Fetch `origin/main` and verify the toolchain update is present.
3. Read the root `Project.toml` version from the current `origin/main`. Compare it against General's `R/RustToolChain/Versions.toml`, any existing registration PR for this package, and any version-bump PR for this release. Reuse a bump that already includes the selected update. If an unrelated version bump or registration is in progress and the correct release version is ambiguous, ask before changing it.
4. If a bump is needed, increment the package version's patch component by one, for example `0.1.14` to `0.1.15`. Change only the top-level `version` in the root `Project.toml`. Branch from the updated `origin/main`, open a version-bump PR into `main`, wait for its required checks and approvals, and merge it. The Julia runtime compatibility entry is independent of the package version.
5. Fetch `origin/main` before registration. Verify that it contains the selected toolchain update and the intended package version. Record the tip commit and its Git tree. Issue-based registration uses the default branch tip at the time of the request, so check that the tip is the revision intended for release.
6. Check issue #5 and any linked General PR for an existing registration of this version and revision. If the version is already registered with the expected tree, proceed to verification. If Registrator is already processing the request or a matching General PR is open, monitor that request. Otherwise, post the exact comment below on issue #5. The user's release request authorizes this comment.

   ```sh
   gh issue comment 5 --repo AtelierArith/RustToolChain.jl --body '@JuliaRegistrator register'
   ```

7. Follow the Registrator reply to the General PR. Verify the package name, version, and source commit in the PR. Monitor its merge and confirm that General's `R/RustToolChain/Versions.toml` lists the expected version and Git tree. If Registrator rejects the request, the published tree differs, or a maintainer decision is required, report the specific issue and link to it. Let the repository's TagBot workflow handle the package tag.

Report the Rust and Julia package versions, the toolchain and version-bump PRs, and the General PR and registration state. Use the merged registry entry to confirm registration.
