class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.53/nova_1.0.53_darwin_arm64.tar.gz"
      sha256 "f1a0cdb74a30dd41c0c365bee85d5fff07af076f6de880fd0caf44e47e63ce5d"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.53/nova_1.0.53_darwin_amd64.tar.gz"
      sha256 "f5a00ce4b2a76de3eb84e31b5c6eccd1b40b88482755dea877873b7d020125a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.53/nova_1.0.53_linux_arm64.tar.gz"
      sha256 "0bdcc2e147101931c80396a97ab7719a7cddeea194ca0fecb9ea7d308cde6e09"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.53/nova_1.0.53_linux_amd64.tar.gz"
      sha256 "5791acfd72b8183a1e61b3b299eb2938fbdabf02be857492acb20f5ca3d5312f"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.53/contrib/providers/boat.py"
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
