class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.48/nova_1.0.48_darwin_arm64.tar.gz"
      sha256 "e078c0f3d9c4ae61cee3925f6417f7edfb9eb8d5d15ded09e15382ef7c9973de"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.48/nova_1.0.48_darwin_amd64.tar.gz"
      sha256 "9ef7d670bcc0aa5bcaeeeaf6d3f6746f16bda69785f5ee252133b6dd9bdd5d83"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.48/nova_1.0.48_linux_arm64.tar.gz"
      sha256 "2e67102621b4fc6c30ae97a093420b0a40c24a7e14c5a0bd9fa556ed37004318"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.48/nova_1.0.48_linux_amd64.tar.gz"
      sha256 "202c64a3961bfc4d6bd152d237dbbb1ce43f198bf38c0b4cd8df3b94058bc4d9"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.48/contrib/providers/boat.py"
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
