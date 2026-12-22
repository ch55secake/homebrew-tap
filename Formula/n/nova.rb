class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.38/nova_1.0.38_darwin_arm64.tar.gz"
      sha256 "42e2dc26909fd5021dee42b95ba7c3e355420f01712de83e62c2b26afcc79f00"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.38/nova_1.0.38_darwin_amd64.tar.gz"
      sha256 "ddf11199fb0111ebd5611a8403d090109eee40e8a5ffb67e1f73b43b8a141ab8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.38/nova_1.0.38_linux_arm64.tar.gz"
      sha256 "0a138ebc31ea7cb424be5b06bf24a6e43987a629026308fbeaf30116daabdea6"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.38/nova_1.0.38_linux_amd64.tar.gz"
      sha256 "e25c2884a28aa9560702e63788346239b1d408f06b1ee3518fef9cd0dae765b5"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.38/contrib/providers/boat.py"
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
