class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.46/nova_1.0.46_darwin_arm64.tar.gz"
      sha256 "166412b9e87d52d2aecb82f4b73fc462ad641c9acfcfc3d540d189d546f6d265"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.46/nova_1.0.46_darwin_amd64.tar.gz"
      sha256 "78c67810eace091c72c7c999ab202b4b9e3df78337e36aaa57951300b2a96a44"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.46/nova_1.0.46_linux_arm64.tar.gz"
      sha256 "660a8ef705f809df2be796469ac04a3e9de65b20b2d112b52a50ee35c73b88d2"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.46/nova_1.0.46_linux_amd64.tar.gz"
      sha256 "5d66932294ea2c50394f61fb6f1f6d71bf57fddcb468105f31e2b9643af3495d"
    end
  end

  resource "boat" do
    url "https://raw.githubusercontent.com/ch55secake/nova/v1.0.46/contrib/providers/boat.py"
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
