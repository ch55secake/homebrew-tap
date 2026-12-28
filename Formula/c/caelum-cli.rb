class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.391/caelum-cli-v0.1.391-aarch64-apple-darwin.tar.gz"
  sha256 "501bf387fae33d5cff7e04ed92959543c02ebcc457442cc01fd27a295e8e77b9"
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
