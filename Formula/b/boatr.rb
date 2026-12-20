class Boatr < Formula
  desc "Command-line interface for Boat sandboxes"
  homepage "https://github.com/caelurium/boat-cli-rs"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.10.1/boatr_0.10.1_darwin_arm64.tar.gz"
      sha256 "2925a787d9dcd8f2fdbbd9accfecad6b0d5f3ccb7566e159666d9bbd0a314ef7"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.10.1/boatr_0.10.1_darwin_amd64.tar.gz"
      sha256 "9fc13ee56e13ae451f4b2e02346599f08e2053bda14762dcef527edf35675d4e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.10.1/boatr_0.10.1_linux_arm64.tar.gz"
      sha256 "370bceb23cf6d2e6262161b9effac023ec13a5ed0eae23551d330037213c8e5c"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.10.1/boatr_0.10.1_linux_amd64.tar.gz"
      sha256 "89469d2655ce6f1eafd859c5e2a348c67703ccb29f5e45631452dfcd98997a10"
    end
  end

  def install
    bin.install "boatr"
  end

  test do
    assert_equal "boatr #{version}", shell_output("#{bin}/boatr --version").strip
  end
end
