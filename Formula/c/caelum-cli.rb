class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.211/caelum-cli-v0.1.211-aarch64-apple-darwin.tar.gz"
  sha256 "6147c17224a5eb12154f4a863517553830b2a08123506bf96f9700e03bbe7aef"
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
