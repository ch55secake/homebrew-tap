class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.43/nova_1.0.43_darwin_arm64.tar.gz"
      sha256 "4a47cc4fba1656c3b1ca00da4a3246d4fc02862ce034e7cad87ba73837255104"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.43/nova_1.0.43_darwin_amd64.tar.gz"
      sha256 "315d6269845a1d9129a39d8dd4f131a068fea6ffd816bf0640e57604f0b9e68d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.43/nova_1.0.43_linux_arm64.tar.gz"
      sha256 "0cd627263db4f2800bbaeae45a3fbe64142bd5557515f428507db31f927b5b7c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.43/nova_1.0.43_linux_amd64.tar.gz"
      sha256 "0409350c1d22cfe9ca399cd4493e63ad16352a9cbc90a0f7573e48adda0ad025"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.43/contrib/providers/boat.py"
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
