class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.45/nova_1.0.45_darwin_arm64.tar.gz"
      sha256 "7a22242a23aa80b578c07ac9e1f82d0485a614397db706e8d6723e6d65b6aa31"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.45/nova_1.0.45_darwin_amd64.tar.gz"
      sha256 "4fb7b0a2a2feac93412924761af8a6b2c0ae12f02389c05b51cd205ce7f99674"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.45/nova_1.0.45_linux_arm64.tar.gz"
      sha256 "ba938a471b6d5b8ab6b4c6bc4cbae990f7c50c06b159163c026f513c6f8ccfb9"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.45/nova_1.0.45_linux_amd64.tar.gz"
      sha256 "6d0e3cd466040f79210ddfba62271878984f4eeb312e69f9d2c7118e8b10bbb7"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.45/contrib/providers/boat.py"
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
