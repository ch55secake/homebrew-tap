class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.214/caelum-cli-v0.1.214-aarch64-apple-darwin.tar.gz"
  sha256 "c381359b41d17ca83533d7f44bc18b61d86036491402a8e507d16380edc16bbc"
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
