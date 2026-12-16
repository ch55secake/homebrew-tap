class Boatr < Formula
  desc "Command-line interface for Boat sandboxes"
  homepage "https://github.com/caelurium/boat-cli-rs"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.9.0/boatr_0.9.0_darwin_arm64.tar.gz"
      sha256 "9e8c2231336257c23aad95d6057af5cca2a5b88b07948842883b2ea40fb6a7b0"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.9.0/boatr_0.9.0_darwin_amd64.tar.gz"
      sha256 "a9da122a34fe85caac98647a85f3c80db04957e4f04b189f668331a9cfe11af9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.9.0/boatr_0.9.0_linux_arm64.tar.gz"
      sha256 "9133da2c8d0e679a98048760c1f2b5d6a53e6525abeaf739d910f94f1235e0e9"
    else
      url "https://github.com/caelurium/boat-cli-rs/releases/download/v0.9.0/boatr_0.9.0_linux_amd64.tar.gz"
      sha256 "35b3335545e31987af4e16bcdd70b1737381717052276a719e50f448ae3498ec"
    end
  end

  def install
    bin.install "boatr"
  end

  test do
    assert_equal "boatr #{version}", shell_output("#{bin}/boatr --version").strip
  end
end
