# herald: one release of the standalone executable, installed for the running
# platform from the GitHub Release and checked against its sha256.
#
# This file is rendered by scripts/render-formula.ts in the herald repository
# (the formula text lives in scripts/herald.rb.tmpl there). The release
# workflow renders it again for every release, so an edit made to this file
# does not survive the next one.
class Herald < Formula
  desc "Orchestrator daemon and CLI that runs Antigravity coding agents"
  homepage "https://github.com/domovikfuture/antigravity-herald"
  version "0.17.0"
  license "MIT"

  # One archive per platform, from the Release of this version. Homebrew takes
  # the branch of the machine it installs on and checks the archive against the
  # digest before anything is unpacked. Every archive is the directory
  # herald-<platform>/ — the executable and, next to it, the examples/ that
  # `herald init` reads.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.17.0/herald-darwin-arm64.zip"
    sha256 "94b59821af552251a4a031f8791194e2a88f169c7bcb704cc7ab7e610f9243d6"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.17.0/herald-darwin-x64.zip"
    sha256 "724f545dfecf960cd408af199af3b567acd10cf32f0c626a558417ffa10e70c8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.17.0/herald-linux-arm64.tar.gz"
    sha256 "1205e55cee9e2a6af6f02120eab461e74403ea99346da7aa9bf3ba2b6d3e8eff"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.17.0/herald-linux-x64.tar.gz"
    sha256 "97b5dcbf6f7076c25687e9fe9cc039fec649f19f6e7a83da0682af48ebc43c49"
  else
    odie "herald is built for macOS and Linux on arm64 and x86_64 only"
  end

  # Homebrew strips the archive's single top-level directory and runs this in
  # the directory that is left: the executable goes to bin/, examples/ to
  # share/herald/examples/ — the second place the executable looks for it (the
  # first is examples/ next to itself), so `herald init` works from the Cellar.
  def install
    bin.install "herald"
    (share/"herald").install "examples"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/herald --version")
  end

  def caveats
    <<~EOS
      herald drives the Antigravity CLI, and neither that CLI nor its Node
      runtime come with this formula: install the `agy` CLI and sign in
      (`agy login`), and have Node 24 or newer on the PATH, before the first
      use.

      The service registered by `herald service install` runs this version's
      executable: run `herald service install` again after `brew upgrade`, so
      the daemon moves to the new binary.
    EOS
  end
end
