class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.35/nova_1.0.35_darwin_arm64.tar.gz"
      sha256 "aa231abb99f99c7d0e77dbf712fabb6d0eaa1a9ce4a4b3fe0eb710116e310c2f"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.35/nova_1.0.35_darwin_amd64.tar.gz"
      sha256 "9a542cca31f63ca1d3251400fa23edad246584d9b08a209e4d5f13bfc9a2e73b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.35/nova_1.0.35_linux_arm64.tar.gz"
      sha256 "dc360d211c346536a2794c009531bf7b0557ebec700f3f339c025abf43fede1a"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.35/nova_1.0.35_linux_amd64.tar.gz"
      sha256 "32aca48e1e834fcc0214baf4da1e156b9f6395eea5366e30c1b68d75a143a610"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.35/contrib/providers/boat.py"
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
