class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.52/nova_1.0.52_darwin_arm64.tar.gz"
      sha256 "3efdbe6dd0d2ccbfcf6151591df5c822d80f3d03f60fb56cbc7fa305ede31c75"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.52/nova_1.0.52_darwin_amd64.tar.gz"
      sha256 "c1594df294e7615fb950631985c2f5d4b09321ef55994a5a05d98984d7dc6c39"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.52/nova_1.0.52_linux_arm64.tar.gz"
      sha256 "a750ba5c13b96c8cf394270bc55ec87dc2e3cb1358883dfc7b611c0fed5d6aa2"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.52/nova_1.0.52_linux_amd64.tar.gz"
      sha256 "62db1f79ece9573b8c0fae95c4ad07e09ae829f6d4472c0e2682b335a5c912ba"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.52/contrib/providers/boat.py"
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
