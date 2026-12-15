class Boatr < Formula
  desc "Command-line interface for Boat sandboxes"
  homepage "https://github.com/caelurium/boat-cli-rs"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v$version/boatr_${version}_darwin_arm64.tar.gz"
      sha256 "$darwin_arm64"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v$version/boatr_${version}_darwin_amd64.tar.gz"
      sha256 "$darwin_amd64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v$version/boatr_${version}_linux_arm64.tar.gz"
      sha256 "$linux_arm64"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v$version/boatr_${version}_linux_amd64.tar.gz"
      sha256 "$linux_amd64"
    end
  end

  def install
    bin.install "boatr"
  end

  test do
    assert_equal "boatr #{version}", shell_output("#{bin}/boatr --version").strip
  end
end
