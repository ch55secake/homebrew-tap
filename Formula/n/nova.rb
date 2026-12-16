class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"
  revision 1

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.19/nova_1.0.19_darwin_arm64.tar.gz"
      sha256 "c63e5d7132f637748a2bc15345aca2549dad3ff970d4845597cd153cd930770c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.19/nova_1.0.19_darwin_amd64.tar.gz"
      sha256 "d361969a729ac072ffd52f74e6b893e9cbb0925eabaeab6d462e26563c2106bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.19/nova_1.0.19_linux_arm64.tar.gz"
      sha256 "e60c2687dadefc57080d01efdc71305dc80da87c74118b13fcd75770f760bcfb"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.19/nova_1.0.19_linux_amd64.tar.gz"
      sha256 "cff2eb8a3c2cc9ef3337256c8d20be9a8d5a1ca89ec86935061ed2800ab961a0"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.19/contrib/providers/boat.py"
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
