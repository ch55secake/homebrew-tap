class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.319/caelum-cli-v0.1.319-aarch64-apple-darwin.tar.gz"
  sha256 "f6dc09ab24d9f375f0770b466175752e5b4baf3bcdeae768942d6ed3e0f3b1c0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "caelum"
  end

  test do
    assert_match "caelum #{version}", shell_output("#{bin}/caelum --version")
  end
end
