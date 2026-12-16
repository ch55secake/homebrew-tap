class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.276/caelum-cli-v0.1.276-aarch64-apple-darwin.tar.gz"
  sha256 "8cf1ad93a52ebc46377f77c1ca12dc70e5dbe47d94acb65aeaea1c2d1473fc66"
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
