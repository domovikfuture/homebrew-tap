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
  version "0.11.0"
  license "MIT"

  # One archive per platform, from the Release of this version. Homebrew takes
  # the branch of the machine it installs on and checks the archive against the
  # digest before anything is unpacked. Every archive is the directory
  # herald-<platform>/ — the executable and, next to it, the examples/ that
  # `herald init` reads.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.11.0/herald-darwin-arm64.zip"
    sha256 "323d2c86c85a6a7a5ade65796ceb7fa44cddfc7c05774d8d123264dad514e58e"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.11.0/herald-darwin-x64.zip"
    sha256 "e556b8af54ec3482fef4e1dd6144ebde0da9d624686d992fa8c05d6ce312bbe7"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.11.0/herald-linux-arm64.tar.gz"
    sha256 "275def60a531050f1a1d93a7b7312e07065aadf8b8fd7758fd896347d7baceaf"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.11.0/herald-linux-x64.tar.gz"
    sha256 "88089a009aaaa8768b2007c8504ea9d0d58f57720027904913f48108463dfbb9"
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
