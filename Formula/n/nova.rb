class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.57/nova_1.0.57_darwin_arm64.tar.gz"
      sha256 "9c41b0b6d395539e3c152b9321d62601165d1024948045da42ffc895fa62f46e"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.57/nova_1.0.57_darwin_amd64.tar.gz"
      sha256 "680b7c191401c63ebbcee0cc11b44de6ff813a6daf0a7ffcdbf355e1a5f628fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.57/nova_1.0.57_linux_arm64.tar.gz"
      sha256 "57db1496d9947e3033986d600a25dd552bf1eab8da226993bc138507b3508214"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.57/nova_1.0.57_linux_amd64.tar.gz"
      sha256 "aadb23459a28603c563580a55f1e7f0b20274d38322919b88cbadf305042993e"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.57/contrib/providers/boat.py"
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
