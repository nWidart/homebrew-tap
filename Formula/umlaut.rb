class Umlaut < Formula
  desc "Generates PlantUML class diagrams from source code"
  homepage "https://github.com/nWidart/umlaut"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.4.0/umlaut-cli-aarch64-apple-darwin.tar.xz"
      sha256 "077c824e797a17b66c37bfda9014cad3829f74cc68da5e462f3d87d5dda652e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.4.0/umlaut-cli-x86_64-apple-darwin.tar.xz"
      sha256 "39059cc67f784521ae1c5a7dbd1321a09a87d0c0c7731f5613d32c7f0e5720a4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.4.0/umlaut-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "56168674a5d7144137946e1d2adb59966dc21ea99d2271bb7a57d32f5ae8358a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.4.0/umlaut-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c5503263d1163b1c298381e84ec6ebe2a2512f05029c719b7e48fd4f73627d63"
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
