class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.282/caelum-cli-v0.1.282-aarch64-apple-darwin.tar.gz"
  sha256 "3a24b494d77459d94aa9f037c7d20482f4260aa0bf85b322351e1f287bac7de4"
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
