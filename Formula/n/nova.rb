class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.55/nova_1.0.55_darwin_arm64.tar.gz"
      sha256 "b627e8c69b86a46448e1fa2a9321af686b384ec746d8598f66aa959409101caa"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.55/nova_1.0.55_darwin_amd64.tar.gz"
      sha256 "19e5d33b8e1bbad1f09c899dbebcb0e47eece1b6d217b55b9bf534ca502d5e9d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.55/nova_1.0.55_linux_arm64.tar.gz"
      sha256 "7b9be3932a819457fc722f2e251f41c13bac1c862623e625413686d8faf0dd03"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.55/nova_1.0.55_linux_amd64.tar.gz"
      sha256 "d0d0c8d663b2b867fcc5d60247e1c4885783549140267d1b9223acb2e2b08d1f"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.55/contrib/providers/boat.py"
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
