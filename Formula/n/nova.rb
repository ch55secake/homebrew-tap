class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.22/nova_1.0.22_darwin_arm64.tar.gz"
      sha256 "78203f9b43c03cb97a9dcdd7db46897f8d7f8ecc2113dfc5e9778928fcbcef80"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.22/nova_1.0.22_darwin_amd64.tar.gz"
      sha256 "8328a86ea23e71e53ee908d81cd9659abafd874a7bc2c5ddc5c4a2bfb5d437ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.22/nova_1.0.22_linux_arm64.tar.gz"
      sha256 "3b33c2b8552dddd6fcaa9f0a8c9a6634a8aa39375083fe253f4701a9bfedae2b"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.22/nova_1.0.22_linux_amd64.tar.gz"
      sha256 "43e5d0337c2d45f2e5ecde7c5cb3bd20eaa792bb7c4f63efc76ec49683db16de"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.22/contrib/providers/boat.py"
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
