# homebrew-tap

The Homebrew tap of [herald](https://github.com/domovikfuture/antigravity-herald), the orchestrator
daemon and CLI that runs Antigravity coding agents.

```bash
brew tap domovikfuture/tap
brew install herald
```

The formula installs the standalone executable of the latest release for the running machine
(macOS on Apple silicon or Intel, Linux on arm64 or x86_64) from the GitHub Release of that
version and verifies the archive against its sha256 before unpacking. The executable goes to
`bin/`, the `examples/` that `herald init` reads to `$(brew --prefix)/share/herald/examples/`.
Neither the `agy` CLI nor its Node runtime come with the formula: install the `agy` CLI, sign in
(`agy login`) and have Node 24 or newer on the PATH before the first use. After `brew upgrade
herald`, run `herald service install` again so the daemon runs the new binary.

## How `Formula/herald.rb` is maintained

The `tap` job of herald's release workflow renders `Formula/herald.rb` for every release
(`scripts/render-formula.ts` over `scripts/herald.rb.tmpl` in the herald repository) from the
sha256 of the four published archives and pushes it here with the commit message
`herald <version>`. An edit made to the formula in this repository does not survive the next
release; change the template in the herald repository instead. When the job cannot run, the
herald README's *Publishing a release* section lists the manual fallback.
