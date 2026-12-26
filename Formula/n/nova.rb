class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.51/nova_1.0.51_darwin_arm64.tar.gz"
      sha256 "6f809a8aa05cd42fc63564e8eca7e45ce9d5a7bc65990f14a1b84363a0800b61"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.51/nova_1.0.51_darwin_amd64.tar.gz"
      sha256 "5b86708ff01a134a3a427cc1aba53ba59642bb56702ce608356ed33b19741a44"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.51/nova_1.0.51_linux_arm64.tar.gz"
      sha256 "98e5d18b4882ad14498522e747ac8dde2d28cc69fbe315b7bc7756f3ea2d450e"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.51/nova_1.0.51_linux_amd64.tar.gz"
      sha256 "d29f179fcb3fc3bf5aaa82fbb801525616466993570d5e99fa49e93b43ef2e4f"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.51/contrib/providers/boat.py"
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
