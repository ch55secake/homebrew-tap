class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.23/nova_1.0.23_darwin_arm64.tar.gz"
      sha256 "ddbf1d8a7134f30e8adbc2da976fc369e883facae2000a1fe88b739ae24b7b38"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.23/nova_1.0.23_darwin_amd64.tar.gz"
      sha256 "e6fcc56f18046f2dd74c8c0f070165c0b80e192207b0514bc67f97ad33460701"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.23/nova_1.0.23_linux_arm64.tar.gz"
      sha256 "dcff7d9251648b569174a3e4296c2325e43c662f719c56c4d6e9510989c61d4c"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.23/nova_1.0.23_linux_amd64.tar.gz"
      sha256 "2a985053e194a7e5cf42c743bc6ccec710bfbc35d316a72162df9fd353c1e3ca"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.23/contrib/providers/boat.py"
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
