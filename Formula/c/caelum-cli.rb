class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.352/caelum-cli-v0.1.352-aarch64-apple-darwin.tar.gz"
  sha256 "112a4e26f9c725a6340c0ea97e54db3924d91255fc4cc9627bb08bf3685d8a69"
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
