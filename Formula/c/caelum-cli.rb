class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.432/caelum-cli-v0.1.432-aarch64-apple-darwin.tar.gz"
  sha256 "e5fd84b164cb89e2a47140962935fa0e6cdefe64a7bd6e90b1ebecb8faeaaba9"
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
