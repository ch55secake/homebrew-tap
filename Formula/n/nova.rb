class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.56/nova_1.0.56_darwin_arm64.tar.gz"
      sha256 "126e7c0b97102e2cafb6121968da5fb5f4cc44874d87a119b2de36c8b4ba8343"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.56/nova_1.0.56_darwin_amd64.tar.gz"
      sha256 "06cb478a6d191765833f253cc1cd4b4d90c602ea4ad37180f3ad14f095ba63cf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.56/nova_1.0.56_linux_arm64.tar.gz"
      sha256 "ae9c2c1d77d539e6bd64a697c8c3807ef3bf61f24ba2e1026c30aa0cf23a77e8"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.56/nova_1.0.56_linux_amd64.tar.gz"
      sha256 "a1f08fae85945a375fd01932105c8cc221444b92bed8e8fee4da79822189e502"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.56/contrib/providers/boat.py"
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
