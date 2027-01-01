class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.58/nova_1.0.58_darwin_arm64.tar.gz"
      sha256 "9cb7478c45105f1b9659c513d9b73986a9559cfaa955a7699ed5297c0a55294f"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.58/nova_1.0.58_darwin_amd64.tar.gz"
      sha256 "5beb42f5e3cd666bdc2e153bc9c4bfa2fb29184281d0ba0f1c86859b972cf35b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.58/nova_1.0.58_linux_arm64.tar.gz"
      sha256 "bcd12b7040cd32320901f4d79c872928c1c6a8ed7be8f7ee38958572887a818f"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.58/nova_1.0.58_linux_amd64.tar.gz"
      sha256 "4f135650b4dcdd834cdad808dad84fd41884b2d0f3edabf82c97e19ac3745c91"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.58/contrib/providers/boat.py"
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
