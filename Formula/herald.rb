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
  version "0.2.2"
  license "MIT"

  # One archive per platform, from the Release of this version. Homebrew takes
  # the branch of the machine it installs on and checks the archive against the
  # digest before anything is unpacked. Every archive is the directory
  # herald-<platform>/ — the executable and, next to it, the examples/ that
  # `herald init` reads.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.2.2/herald-darwin-arm64.zip"
    sha256 "364769cc8f5a2fbd5767faf296e18a74cae84377250b7bc259d9d199e49ec4a0"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.2.2/herald-darwin-x64.zip"
    sha256 "a2e6aae1d47163bc6de53e6821505d3254c0b5b24fa1c9069e08fb399f540c65"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.2.2/herald-linux-arm64.tar.gz"
    sha256 "77188e060f1ac65306426183e3f40a8102bd0a8464a42c098e5fea251574a502"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.2.2/herald-linux-x64.tar.gz"
    sha256 "6144bc065fa085e86625f985cde2a1fd2bea59e11f106041a78e5dd4970caa1b"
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
