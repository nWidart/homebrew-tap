class Umlaut < Formula
  desc "Generates PlantUML class diagrams from source code"
  homepage "https://github.com/nWidart/umlaut"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.0/umlaut-cli-aarch64-apple-darwin.tar.xz"
      sha256 "9f65d210db88ebaeca39d55b068253f00e2c40a5a8a4ce097638d8d7fb22d294"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.0/umlaut-cli-x86_64-apple-darwin.tar.xz"
      sha256 "f59d573669b111e0004e118bdd891f00a2ca61a5063d830411e9e8734dc44b8a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.0/umlaut-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c77806a34381087eec94c55345a65aee31da65aee3d5081aaedd202d9ccc51a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.0/umlaut-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "036ed8944c5d57286eb38f33cffab54b682cd42066701c420b9864cc7bb4d6e6"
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
