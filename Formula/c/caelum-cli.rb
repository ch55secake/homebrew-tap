class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.330/caelum-cli-v0.1.330-aarch64-apple-darwin.tar.gz"
  sha256 "5ccad33d4ddb44e0389fa6bb4303aca16644ed1efa6a36f8bfc5232b73f82ddb"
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
