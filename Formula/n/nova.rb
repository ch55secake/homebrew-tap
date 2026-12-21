class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.32/nova_1.0.32_darwin_arm64.tar.gz"
      sha256 "eb483535aeb9a7224769797753ea76519fc64be4ff63ca39df6e1871871b828d"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.32/nova_1.0.32_darwin_amd64.tar.gz"
      sha256 "51e2b091e3494673cf75e9681096d4017eac02df83dcc4620f30c2ea6c1b564f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.32/nova_1.0.32_linux_arm64.tar.gz"
      sha256 "d40576d174a5a3dfa3399ed5d14bbbcb72469c7eebb98d2667550cb6bf8ff5e3"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.32/nova_1.0.32_linux_amd64.tar.gz"
      sha256 "32d0acf1b647d339ec97870dcf5aafb72037a60e0f7d3006e9dcab2d0dff003a"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.32/contrib/providers/boat.py"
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
