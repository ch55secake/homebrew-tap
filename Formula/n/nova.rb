class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.21/nova_1.0.21_darwin_arm64.tar.gz"
      sha256 "d1ca756e41305dff17c023448c7f002113174b4de346be1f5858719a1f274ef6"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.21/nova_1.0.21_darwin_amd64.tar.gz"
      sha256 "c7894325914e6f74646704a9ab7fe180608b45cc35fd14ee243ffe4958ab72ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.21/nova_1.0.21_linux_arm64.tar.gz"
      sha256 "7a52e26726111dd415ce2ef9d913ca484ed1b21963cc79f4fd598a9b3d723cb5"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.21/nova_1.0.21_linux_amd64.tar.gz"
      sha256 "6615122e6f84e130b552de2f6808c9e4ac2969cecd97bf72f7011130c41ec13c"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.21/contrib/providers/boat.py"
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
