class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.49/nova_1.0.49_darwin_arm64.tar.gz"
      sha256 "e585117c6824a92c56001c35ac4f05f8d701aaf4f40577dfd62f004b48a53de9"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.49/nova_1.0.49_darwin_amd64.tar.gz"
      sha256 "ff68987ab80d624176f425f70e764957e6f8bcc6d7391c440ca5d578686c4e0c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.49/nova_1.0.49_linux_arm64.tar.gz"
      sha256 "c5f24f19beb02cdf4e1e4d815b36d543e171760817d94d36773a665689b96831"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.49/nova_1.0.49_linux_amd64.tar.gz"
      sha256 "2a399edfde45604dc7911e205e8ee7ef701c22b242301ae4951cf9bd77aa1736"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.49/contrib/providers/boat.py"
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
