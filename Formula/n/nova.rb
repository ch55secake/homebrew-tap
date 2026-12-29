class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.54/nova_1.0.54_darwin_arm64.tar.gz"
      sha256 "10ac45511fc6c8accf26fb541c6c9185c2aeb7a785a74f987dbd1cbc7beee294"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.54/nova_1.0.54_darwin_amd64.tar.gz"
      sha256 "0adfad0720c61c2e09b8d9a60bdf322da1468fd621e493d95e14b9bbe9bfb179"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.54/nova_1.0.54_linux_arm64.tar.gz"
      sha256 "fb5337272aea63f4d2bfb0ed7c0f16b9cd692dd46f4f8739646c3a80f214bd2c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.54/nova_1.0.54_linux_amd64.tar.gz"
      sha256 "403c3c58657c2732ab3569f61fd73c0d56b31f9fe1f577832997c1b7cdea4d5a"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.54/contrib/providers/boat.py"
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
