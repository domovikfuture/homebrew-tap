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
  version "0.6.0"
  license "MIT"

  # One archive per platform, from the Release of this version. Homebrew takes
  # the branch of the machine it installs on and checks the archive against the
  # digest before anything is unpacked. Every archive is the directory
  # herald-<platform>/ — the executable and, next to it, the examples/ that
  # `herald init` reads.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.6.0/herald-darwin-arm64.zip"
    sha256 "e16651101f40e792242b2466f4cb9855d997ab18c22b604b1c67e99d8e6bb70d"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.6.0/herald-darwin-x64.zip"
    sha256 "4ba6bf35e8f365b196d990c3fd7acfceda2d9690c84737f437448519c20e8c32"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.6.0/herald-linux-arm64.tar.gz"
    sha256 "ac597a20c3eab2340ad86b80c7de59a3cc24839e5f7c98d89840f567c5d30ac7"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.6.0/herald-linux-x64.tar.gz"
    sha256 "eb4f18e0b7be58f1dfd20916223adc939c9307085d302869c0af3ac859271c3a"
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
