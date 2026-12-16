class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.20/nova_1.0.20_darwin_arm64.tar.gz"
      sha256 "2b1a17f07f7e02d60045c34b0502be6ccea397cb57c6fb97a5c8075128f73aac"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.20/nova_1.0.20_darwin_amd64.tar.gz"
      sha256 "3d1c656622a226159405d9a7976214553799fac924faafec21d680db3f4cab06"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.20/nova_1.0.20_linux_arm64.tar.gz"
      sha256 "0a00cfc95688c4ea3a39d2585488c6aead27d8ba1d61bef0e0e40ebf559e0686"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.20/nova_1.0.20_linux_amd64.tar.gz"
      sha256 "8d91b75325dc1c5320faba41b2cec764ba3ec432262bcde96ce59a69e9e57432"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.20/contrib/providers/boat.py"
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
