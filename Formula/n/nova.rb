class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.24/nova_1.0.24_darwin_arm64.tar.gz"
      sha256 "c6dd3f07b682f1cbeb2620a2e40243c2b9194950cfcb161d922c6392cfce9459"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.24/nova_1.0.24_darwin_amd64.tar.gz"
      sha256 "7f217b6ad19c8b3a9aa7a62a2ed12d39a79cd5a6bfb685f38e7d1f70713bb422"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.24/nova_1.0.24_linux_arm64.tar.gz"
      sha256 "251931029b2a4279e7cfbd3dda0acaf079ab324002872eb879a8436278838484"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.24/nova_1.0.24_linux_amd64.tar.gz"
      sha256 "292777f6ac54e3073524577cbb6d29b132fefdf0a9e0995b2bc451a6f51a2d4a"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.24/contrib/providers/boat.py"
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
