class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.262/caelum-cli-v0.1.262-aarch64-apple-darwin.tar.gz"
  sha256 "fd70c83a181e5cfd4d6f30060f41256eb20ddbb71f6244457a08316fb111ced2"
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
