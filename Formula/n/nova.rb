class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.27/nova_1.0.27_darwin_arm64.tar.gz"
      sha256 "8c6ce4b11200759fbe55de6eb936d06dc4006001ece2c7c6629d2ca8a109203e"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.27/nova_1.0.27_darwin_amd64.tar.gz"
      sha256 "3e66fdc3cd42e1a86e66e33b8171a357cb143e242e0942477c1e56ff00afcb17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.27/nova_1.0.27_linux_arm64.tar.gz"
      sha256 "1d0db071123ccf97141ae8f5a9d800939d2c2611a4fdcea8338bdeed7f13e0bc"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.27/nova_1.0.27_linux_amd64.tar.gz"
      sha256 "e93d0079a308210e951cd18a4d668523fdf9e82c92d770b736550957cdb76750"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.27/contrib/providers/boat.py"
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
