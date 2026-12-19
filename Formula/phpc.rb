class Phpc < Formula
  desc "Compile selected PHP functions and package PHP applications"
  homepage "https://github.com/nWidart/phpc"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm
    url "https://github.com/nWidart/phpc/releases/download/v#{version}/phpc-sdk-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "83a43076657a1935fd9d1a2b7c8185961ab475ff0e9283e8c08811bbc6d6860f"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/phpc/releases/download/v#{version}/phpc-sdk-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5858a002c01080a320db079f5ef4da0790cce5338cfa9756b1521fdf3fd9895d"
    else
      url "https://github.com/nWidart/phpc/releases/download/v#{version}/phpc-sdk-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cfb65f7bf97faa966a6064cc4103f3e0422ec49de3cef6d4629d2e5e3abec33"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/phpc"
  end

  test do
    assert_equal "phpc #{version}", shell_output("#{bin}/phpc --version").strip
    assert_match "compile --docker", shell_output("#{bin}/phpc --help")
    assert_match "OK  phpc compile", shell_output("#{bin}/phpc doctor")
  end
end
