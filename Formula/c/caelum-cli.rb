class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.225/caelum-cli-v0.1.225-aarch64-apple-darwin.tar.gz"
  sha256 "75055d59206b8217dec2e08f585f7eceaa0e87d572150aa40a4f13ddf13ede3a"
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
