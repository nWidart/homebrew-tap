class Herdview < Formula
  desc "Live CPU and memory per coding agent, in your terminal"
  homepage "https://github.com/nWidart/herdview"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/herdview/releases/download/v0.1.0/herdview-aarch64-apple-darwin.tar.xz"
      sha256 "9420cde43ac678d45f3fe4e297b72ac30fd871193e151f882246a69106fb268b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/herdview/releases/download/v0.1.0/herdview-x86_64-apple-darwin.tar.xz"
      sha256 "b99fd9a34d50b9b4c7c06a24b2cf41550ece561cce68b419196c7e314f6e3a2b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/herdview/releases/download/v0.1.0/herdview-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "93fc756cad0f9cf309f1a60c6ee058583902989b4bc73f3d9417719a41d72cae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/herdview/releases/download/v0.1.0/herdview-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "620a6c2e5f867b2e15f49f8ae139c4ff433cc959facee25968765659e147d3c5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "herdview"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "herdview"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "herdview"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "herdview"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
