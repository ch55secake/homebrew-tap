class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.345/caelum-cli-v0.1.345-aarch64-apple-darwin.tar.gz"
  sha256 "80be93678d019d81984e6180b45842f94100c6f3dbf4c9aeec949a17d769c771"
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
