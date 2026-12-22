class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.41/nova_1.0.41_darwin_arm64.tar.gz"
      sha256 "3af59cd0b724e9775abb9a9bbf08850bfbd5be41191fbe4c7666969faf131d42"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.41/nova_1.0.41_darwin_amd64.tar.gz"
      sha256 "e6e4566ee82b8da5124a99976c432576f5ecb8c1817a3c4df4bde436585a4d08"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.41/nova_1.0.41_linux_arm64.tar.gz"
      sha256 "0a0297e05350af65b8cefeda98703dec3068c2425cc568bc9fcd032370ec3f0c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.41/nova_1.0.41_linux_amd64.tar.gz"
      sha256 "9c1c694bc5a1490b40baddcf594920e9c3bb39bdccb128884dfec5317938aa55"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.41/contrib/providers/boat.py"
    sha256 "ed00a511b5010075aeedb85c22f90c96381d1262f9b5c829e66113f623423292"
  end

  def install
    bin.install "nova"
    libexec.install resource("boat")
    system bin/"nova", "integrate", "agents", "--dir", libexec/"agents"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
    assert_path_exists libexec/"boat.py"
    assert_path_exists libexec/"agents/init.zsh"
    assert_path_exists libexec/"agents/bin/cargo"
    assert_match "installed", shell_output("#{bin}/nova integrate status --dir #{libexec}/agents")
  end
end
