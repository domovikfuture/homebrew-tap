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
  version "0.9.0"
  license "MIT"

  # One archive per platform, from the Release of this version. Homebrew takes
  # the branch of the machine it installs on and checks the archive against the
  # digest before anything is unpacked. Every archive is the directory
  # herald-<platform>/ — the executable and, next to it, the examples/ that
  # `herald init` reads.
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.9.0/herald-darwin-arm64.zip"
    sha256 "21cdbd1d1f0b7906520e53d4860bedb557574a22a5c407bf72a41f2eaee187a5"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.9.0/herald-darwin-x64.zip"
    sha256 "cb50ca790cd336ad3803b2c7c351d5069f6c90feb7a7bfecbfbdcf9eec22a3f8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.9.0/herald-linux-arm64.tar.gz"
    sha256 "af32fe70f06a10007a6e7acb814ee95b25bb4874b90b1c52a50d3d3aeee72881"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/domovikfuture/antigravity-herald/releases/download/v0.9.0/herald-linux-x64.tar.gz"
    sha256 "ec4e05cf71922a9ed4ce692c48910eb92cae022ea18a6e47e8391ed042a4c8e9"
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
