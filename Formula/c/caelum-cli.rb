class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.366/caelum-cli-v0.1.366-aarch64-apple-darwin.tar.gz"
  sha256 "ec00000347e7c33dbcef0f50d3147f324b6ebf82cd4ab44e38c09d452b0dece3"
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
