class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.30/nova_1.0.30_darwin_arm64.tar.gz"
      sha256 "b902b1d39288224cdf1c0ce1505cfd3edad5d3f976056c5a93eb3f41109817f4"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.30/nova_1.0.30_darwin_amd64.tar.gz"
      sha256 "ad37cefbb3d070c5b8655f9fbe138d1137e7f67f7ebfec099a81c3335a160860"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.30/nova_1.0.30_linux_arm64.tar.gz"
      sha256 "83c0a424fe14726347dda45400cf7a961b19f08277a9f436bbbc9d0a26b8527a"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.30/nova_1.0.30_linux_amd64.tar.gz"
      sha256 "b5a4c944bb3e22c0263a3c3fd3d9dca25005fa598b4471a162c73af224bd6816"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.30/contrib/providers/boat.py"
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
