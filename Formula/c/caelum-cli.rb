class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.361/caelum-cli-v0.1.361-aarch64-apple-darwin.tar.gz"
  sha256 "a01cba14940c4d0f3a22ca59f0cbb91caf91f5872bc9c37a48f2732531e5a785"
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
