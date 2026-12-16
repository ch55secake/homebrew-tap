class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.28/nova_1.0.28_darwin_arm64.tar.gz"
      sha256 "449afb4ee2871c883a9011e36a615ade4a1f495d716e0fa1332ab678a22a647c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.28/nova_1.0.28_darwin_amd64.tar.gz"
      sha256 "e56d235aa12da5f5bd4ba626ea23fee1bb7774cc39e72b279df9b88c91686a3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.28/nova_1.0.28_linux_arm64.tar.gz"
      sha256 "46608f069c40c5da96b3c4cf7d91eb4c9c160263952b3956c24102d486c70689"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.28/nova_1.0.28_linux_amd64.tar.gz"
      sha256 "2adfadc53a1bc7d299561ce9e61c70b6240b89cc8a76d5b518df218bb55f8034"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.28/contrib/providers/boat.py"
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
