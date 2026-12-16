class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.26/nova_1.0.26_darwin_arm64.tar.gz"
      sha256 "a68969694bb553a002728416a74e2bb699e5877f16a854309c57455c9a82d3d1"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.26/nova_1.0.26_darwin_amd64.tar.gz"
      sha256 "21e32c5b1407fe84202300470ac7ad0393cb863075f3f42742fa51b2a74e4e5d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.26/nova_1.0.26_linux_arm64.tar.gz"
      sha256 "dfcfdba134616705fa87c5faeb54850e9d23b56c9cd35e6fb34e3d0e52dcc4cf"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.26/nova_1.0.26_linux_amd64.tar.gz"
      sha256 "5a6c2f660dc818cb5977f4bf4a6f4908c9df3fd1adc0473e098c86e9b365f085"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.26/contrib/providers/boat.py"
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
