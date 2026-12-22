class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.42/nova_1.0.42_darwin_arm64.tar.gz"
      sha256 "e55049c8b252d4655e73f2ec9b13dfc626fec5c6f86a7d158f19266ee2146a7c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.42/nova_1.0.42_darwin_amd64.tar.gz"
      sha256 "6c9b824125f28ebdcd9ecfa1786c6030c2e26b5040ab2d1b897a782a9e404ef1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.42/nova_1.0.42_linux_arm64.tar.gz"
      sha256 "d4fc087abd7c99d650671feabf387e9f845dce383127fbc94b9da53dae64bec4"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.42/nova_1.0.42_linux_amd64.tar.gz"
      sha256 "7a762148c57d899eec8b6200e40aaf2692acb96566fba0c6893461a9f9238dd0"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.42/contrib/providers/boat.py"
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
