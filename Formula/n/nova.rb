class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.36/nova_1.0.36_darwin_arm64.tar.gz"
      sha256 "7a3ba73789f2afa3e3af08e3682152d78eff4714cd907baceea3d42f15cfcec5"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.36/nova_1.0.36_darwin_amd64.tar.gz"
      sha256 "c0bd0cdca40d8059bb58544ac7109d8a33e8acd45e5359459da3e25c87693b98"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.36/nova_1.0.36_linux_arm64.tar.gz"
      sha256 "186c2f7bf956b952bb6ed0975d564be1ba74f40c071594ba3344dc722aea175f"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.36/nova_1.0.36_linux_amd64.tar.gz"
      sha256 "b8b62effbba52711ecf5a709ced5ca89dcfdb4e8f590a374eb0159c0b3c87259"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.36/contrib/providers/boat.py"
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
