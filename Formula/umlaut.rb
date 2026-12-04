class Umlaut < Formula
  desc "Generates PlantUML class diagrams from source code"
  homepage "https://github.com/nWidart/umlaut"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.1/umlaut-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d5fc8fe62ac4563a6d64989830d69e8631fd4a89c66b3a979b1a6d97a52b7442"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.1/umlaut-cli-x86_64-apple-darwin.tar.xz"
      sha256 "b7c8556915121f4e30d334275f638e401696d1aebfcb328ee20c43dcef40dc9d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.1/umlaut-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "94388c57f77a9c1465bfb22790a5c1d5e8876ffbfd928d10468633d24431f53d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.1/umlaut-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8c5666fe223607094c05820f6a419ec9fada52a2cccae06141be914f8d4c1b2f"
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
      bin.install "umlaut"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "umlaut"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "umlaut"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "umlaut"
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
