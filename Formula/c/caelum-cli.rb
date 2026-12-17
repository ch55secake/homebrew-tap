class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.288/caelum-cli-v0.1.288-aarch64-apple-darwin.tar.gz"
  sha256 "7a66cfe68864367aef60c6c1243d88922b6649190a6c486c1f52594d9bb651f6"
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
