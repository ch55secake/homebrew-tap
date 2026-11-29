class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.203/caelum-cli-v0.1.203-aarch64-apple-darwin.tar.gz"
  sha256 "cc3a6669e4a8f9bdd8282dfa701566900f668d8ccab484923ee360493b5581de"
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
