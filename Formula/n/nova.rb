class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.40/nova_1.0.40_darwin_arm64.tar.gz"
      sha256 "7dec23843aebf78f760f19a57c7bd255a491effb2f33692029d2ef96406c884d"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.40/nova_1.0.40_darwin_amd64.tar.gz"
      sha256 "17975cfdeced03c6fdcbe5dc77e5d123a45818fb62e8143ac08fe40ea0b97df8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.40/nova_1.0.40_linux_arm64.tar.gz"
      sha256 "2bda58faf17f27c795a605defa95f2c209a5cec8ff44fd6f6ddd750a0780b92b"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.40/nova_1.0.40_linux_amd64.tar.gz"
      sha256 "2cb55ba72dbf3d998d1d3ed67d101221ed8512e4cfdcb1beafb39e76b3c0d5c4"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.40/contrib/providers/boat.py"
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
