class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.31/nova_1.0.31_darwin_arm64.tar.gz"
      sha256 "6905e8e0b395fa94b290ead61c11cbcebe91af64ccd292b3bc923e1cbcf33865"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.31/nova_1.0.31_darwin_amd64.tar.gz"
      sha256 "16341ace0f8d3f1bbfc65cbe901694742723e0333fd6966c3d6c40a129bf9672"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.31/nova_1.0.31_linux_arm64.tar.gz"
      sha256 "d47463c7830b9ab4eea9858501453c72be6d94285b8bceffab8de81945b49b9d"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.31/nova_1.0.31_linux_amd64.tar.gz"
      sha256 "83c3bc485bca1fcd9bc50c7ea1e44302adf8aa194132e4de02e5a87787eedea3"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.31/contrib/providers/boat.py"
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
