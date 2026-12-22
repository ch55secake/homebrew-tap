class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.39/nova_1.0.39_darwin_arm64.tar.gz"
      sha256 "b4d0b15560f4d7dced9300f2a88fd1cd156ddeb76fa14e9343dedf7d201840d0"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.39/nova_1.0.39_darwin_amd64.tar.gz"
      sha256 "d27e0137c471673a6f24e3faaf0f56e9c3e70a9ba66129dc6659f9ad63108a6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.39/nova_1.0.39_linux_arm64.tar.gz"
      sha256 "827bc6a07765d04166f7106b0c3f515cc2749e97a1f6fcb90048300d861f676f"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.39/nova_1.0.39_linux_amd64.tar.gz"
      sha256 "5e76370129d1d0ba1e7f7744fb28d0091074fd3553f5a8179e073792a75ba762"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.39/contrib/providers/boat.py"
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
