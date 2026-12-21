class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.33/nova_1.0.33_darwin_arm64.tar.gz"
      sha256 "01d6482ec888bee870a7ea0a74493d7e0ac54d7977161594440f76ec9b284f59"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.33/nova_1.0.33_darwin_amd64.tar.gz"
      sha256 "b63612913ea0ff61431fa15b0c617d3ce4e033553d4715af19cf71f0c13f538b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.33/nova_1.0.33_linux_arm64.tar.gz"
      sha256 "5c266458a1fab81a70895e1998892c170b31746e94b4860aaf8b8b4dc419a1fe"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.33/nova_1.0.33_linux_amd64.tar.gz"
      sha256 "f81c248f1ec97a291851a5cdfc84a39ae00aa0d4749efda585854460ab43c840"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.33/contrib/providers/boat.py"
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
