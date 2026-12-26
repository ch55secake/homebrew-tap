class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.47/nova_1.0.47_darwin_arm64.tar.gz"
      sha256 "03a39c628f96bfc93ec4720764320e655ce0a6ea144e2c1f9a578dd1b058b34b"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.47/nova_1.0.47_darwin_amd64.tar.gz"
      sha256 "a001b012d282a943ff8c0cabdda6f03701f657f18c35bbf916732d3888fb4faf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.47/nova_1.0.47_linux_arm64.tar.gz"
      sha256 "47a198c33f01d1afe02ae729cdfb04a1f2f8b7733e858a51bb8f3c361aca3c8a"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.47/nova_1.0.47_linux_amd64.tar.gz"
      sha256 "893251c9c8a65aa3473baabfe5f2f98d73fdd988d5c749cc67c995e61e5af735"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.47/contrib/providers/boat.py"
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
