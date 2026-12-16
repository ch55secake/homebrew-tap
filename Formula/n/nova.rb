class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.25/nova_1.0.25_darwin_arm64.tar.gz"
      sha256 "7763011b431145b9bb08a8734c4bd01e218e58bb64b5a2dc37cae26a10ae815f"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.25/nova_1.0.25_darwin_amd64.tar.gz"
      sha256 "82a07e1df03ec2139f0c789b06edd3febe6781d2d432dc51a0fec066c6f1fdcb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.25/nova_1.0.25_linux_arm64.tar.gz"
      sha256 "f197a4c028546074770ac4dc0c3289220dd6eeea61cd97796ee9d2ad71c6aeb6"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.25/nova_1.0.25_linux_amd64.tar.gz"
      sha256 "0126d1716befbc087677029a77ac6e21e04b6f19b494c1b5cce28ac85db209cf"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.25/contrib/providers/boat.py"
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
