class Herdview < Formula
  desc "Live CPU and memory per coding agent, in your terminal"
  homepage "https://github.com/nWidart/herdview"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/herdview/releases/download/v0.1.1/herdview-aarch64-apple-darwin.tar.xz"
      sha256 "c43363c92ebb799f9020912ba3f1a7a4184210780998da15f6236cfe4e207986"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/herdview/releases/download/v0.1.1/herdview-x86_64-apple-darwin.tar.xz"
      sha256 "3e7c9b96a68843eb7dfa95d3b98ac60d960ca043851e75a712c95f22ad2e1675"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/herdview/releases/download/v0.1.1/herdview-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "60c129d70703e6d6bb13b93971555ef00e34677ca536104213d567526efff144"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nWidart/herdview/releases/download/v0.1.1/herdview-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f5c5211ce85df10245b0cfb23991c1e956041912181a12b6ed006a3245876c9e"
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
