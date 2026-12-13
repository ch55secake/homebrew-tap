class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.258/caelum-cli-v0.1.258-aarch64-apple-darwin.tar.gz"
  sha256 "54054b015dda85bac9cadbd74b204acd3ac7c06775a98ed929c69ff2192baa81"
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
