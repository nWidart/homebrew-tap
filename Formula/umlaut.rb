class Umlaut < Formula
  desc "Generates PlantUML class diagrams from source code"
  homepage "https://github.com/nWidart/umlaut"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.2/umlaut-cli-aarch64-apple-darwin.tar.xz"
      sha256 "96f28cc50f6d8dd270508c30863d4e4e2e3521e3240c9c70bce11b372fad10e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.2/umlaut-cli-x86_64-apple-darwin.tar.xz"
      sha256 "fbec8ce25e50f6240e602510fcff2690708a3d4b87ac3effd2dc9703906f80f1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.2/umlaut-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f9d5362542643476365e938bc49ee6acf9a6d703f2658f5735be36e9ac0a01f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.3.2/umlaut-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "57ce369d4fde154a1542f98e163b1a5334b39364b06068259c8d34933939ae2c"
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
