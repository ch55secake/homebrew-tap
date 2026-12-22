class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.37/nova_1.0.37_darwin_arm64.tar.gz"
      sha256 "3cddd926a4cfcd52aaea438e9812ca02cffb97421e9e64ba0f4262840535352e"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.37/nova_1.0.37_darwin_amd64.tar.gz"
      sha256 "3c25ad4910ea5beb674ec8a86f742b9593734702db9b73f19d19200bf565693e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.37/nova_1.0.37_linux_arm64.tar.gz"
      sha256 "1f9475efa0b8aab230a7a84ac74687a5d0cce1d9dbe1cace2a9d07daf252488c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.37/nova_1.0.37_linux_amd64.tar.gz"
      sha256 "e7942dde35695aa7ace6052b6778a934f0201173dd153c9a4aaa034fc9f58eb6"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.37/contrib/providers/boat.py"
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
