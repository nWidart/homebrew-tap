class Phpc < Formula
  desc "Compile selected PHP functions and package PHP applications"
  homepage "https://github.com/nWidart/phpc"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm
    url "https://github.com/nWidart/phpc/releases/download/v#{version}/phpc-sdk-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "fb5dfc0c88f6110b5ac701ec0a63d34ae62bd6c17f403c2ed66880c6c45cd42e"
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nWidart/phpc/releases/download/v#{version}/phpc-sdk-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "115cb9e68656481f5dff8ea2c1b36ce914e8d06aaf168acaf76aa117633473f4"
    else
      url "https://github.com/nWidart/phpc/releases/download/v#{version}/phpc-sdk-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2f9af75b8f7b4f8f4009b0cd227e09c1be503c5619a4922e7bd85230eccb9a1"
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
