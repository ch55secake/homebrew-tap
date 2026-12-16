class Boatr < Formula
  desc "Command-line interface for Boat sandboxes"
  homepage "https://github.com/caelurium/boat-cli-rs"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.6.0/boatr_0.6.0_darwin_arm64.tar.gz"
      sha256 "8d76dcb09df84b7fdc5ccc1f81119714b8a8e948d89af7b068b94df432d804e1"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.6.0/boatr_0.6.0_darwin_amd64.tar.gz"
      sha256 "70fe7025ec6f7bbfa76f595a20c5b9050ace7bcfa082e3baf49ee130206211a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.6.0/boatr_0.6.0_linux_arm64.tar.gz"
      sha256 "4e0565e5c776524a84c18dbec01f9205e373085131dfb9ee8eeaa169e3081ae3"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.6.0/boatr_0.6.0_linux_amd64.tar.gz"
      sha256 "58afa217af1a02890c34272522b9c2cd21be89da07b71e743bf00cc196604b80"
    end
  end

  def install
    bin.install "boatr"
  end

  test do
    assert_equal "boatr #{version}", shell_output("#{bin}/boatr --version").strip
  end
end
