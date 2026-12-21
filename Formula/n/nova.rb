class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.34/nova_1.0.34_darwin_arm64.tar.gz"
      sha256 "ce946e9e6811e4dcea6b13cf35a8615a85be53f726f7746dea194c96e15804d6"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.34/nova_1.0.34_darwin_amd64.tar.gz"
      sha256 "44e75d53b7a8bbe901b1c299cd8514e0700e7982dc00c80db0313aefbdf954fa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.34/nova_1.0.34_linux_arm64.tar.gz"
      sha256 "a610e0155b4e78dc40f6df918159d027f5d6be8560e99a6e81ebe2cbb0b1e3bf"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.34/nova_1.0.34_linux_amd64.tar.gz"
      sha256 "de3d889f1336541425a3be2fc5254a2677248e6d18e3772ad1e6f7b1fac917fa"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.34/contrib/providers/boat.py"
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
