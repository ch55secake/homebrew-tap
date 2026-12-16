class Boatr < Formula
  desc "Command-line interface for Boat sandboxes"
  homepage "https://github.com/caelurium/boat-cli-rs"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.10.0/boatr_0.10.0_darwin_arm64.tar.gz"
      sha256 "3c5a20bdd73ef7c1ed6f2e9920b4315f51825aa5a8e97f56e38c102f418d2225"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.10.0/boatr_0.10.0_darwin_amd64.tar.gz"
      sha256 "8032f3a00dd58899966235cc7110a269d38fa171a8dcadc005c6bbdbd33a8d29"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.10.0/boatr_0.10.0_linux_arm64.tar.gz"
      sha256 "c4c4144ca7af86ebb1888e12a50473b257c75935a790ffbbc75d75fd1f23bb8f"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.10.0/boatr_0.10.0_linux_amd64.tar.gz"
      sha256 "e3e603a9ea09a46292d582bb2666d7a747f25076ae27a1489b71b8c9b8f4ca47"
    end
  end

  def install
    bin.install "boatr"
  end

  test do
    assert_equal "boatr #{version}", shell_output("#{bin}/boatr --version").strip
  end
end
