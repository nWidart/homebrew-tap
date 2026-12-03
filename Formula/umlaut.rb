class Umlaut < Formula
  desc "Generates PlantUML class diagrams from source code"
  homepage "https://github.com/nWidart/umlaut"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.1.0/umlaut-cli-aarch64-apple-darwin.tar.xz"
      sha256 "358410d146a1551d1f25c0f11d8fc24cc3f5598a2911d98e2efcaff2e315cd52"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.1.0/umlaut-cli-x86_64-apple-darwin.tar.xz"
      sha256 "9e83ad2d82f7baae9bddc615457b0b18e39733957c1e411f7ba6aa4eb7726691"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/umlaut/releases/download/v0.1.0/umlaut-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4f926723971ce0a5dc74cb4da97f1acc68479978663dc5c21acaea675a412eca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/umlaut/releases/download/v0.1.0/umlaut-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "14663e0fe26fa2d800c2ac94226672d94bf4d58d14378da3c2ef4b242986d77f"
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
