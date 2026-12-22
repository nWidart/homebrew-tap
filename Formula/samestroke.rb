class Samestroke < Formula
  desc "Generates PlantUML class diagrams from source code"
  homepage "https://github.com/samestroke/samestroke"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/samestroke/samestroke/releases/download/v0.6.0/samestroke-cli-aarch64-apple-darwin.tar.xz"
      sha256 "773a630a409e4044f0fbbe6280439af20cba60a90de0be744859e3a0b0c47bb1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/samestroke/samestroke/releases/download/v0.6.0/samestroke-cli-x86_64-apple-darwin.tar.xz"
      sha256 "abf90a6072c50692dc0f2db39506e7411d7d90f925f043193072c6646fca798e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/samestroke/samestroke/releases/download/v0.6.0/samestroke-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e55a99c204bcb3773f3c2629289dfa3d780f2cb5aabb8abda45d6c8cf9ad7900"
    end
    if Hardware::CPU.intel?
      url "https://github.com/samestroke/samestroke/releases/download/v0.6.0/samestroke-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "96b772d44594760b0e61663551fe4537ce1fc0f6e817b00d4d328070430673af"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "samestroke"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "samestroke"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "samestroke"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "samestroke"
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
