class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.325/caelum-cli-v0.1.325-aarch64-apple-darwin.tar.gz"
  sha256 "19046df8da11a36811ffbb06d3fe38374ff2181e13e4095068dd5b425ed51a83"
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
