class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.416/caelum-cli-v0.1.416-aarch64-apple-darwin.tar.gz"
  sha256 "63ffdb991cc93e8fef9bb6db83b17e4105ffb079696677a2f9ba890969d1257d"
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
