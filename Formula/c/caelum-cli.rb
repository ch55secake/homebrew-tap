class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.418/caelum-cli-v0.1.418-aarch64-apple-darwin.tar.gz"
  sha256 "87ff07fe9553efd5216e87565ac535c33d9bc136a56ee003587d8cb8b1d43e0f"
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
