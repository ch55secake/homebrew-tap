class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.395/caelum-cli-v0.1.395-aarch64-apple-darwin.tar.gz"
  sha256 "126d4527141a7bebf3018e937174b58f4e8b9bb9bfb5f523ca93672e5a47cac4"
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
