class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.425/caelum-cli-v0.1.425-aarch64-apple-darwin.tar.gz"
  sha256 "5966ba5769aee3716f105cc94d24faf348b3a5395707e2655d81ce6d56ec7e46"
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
