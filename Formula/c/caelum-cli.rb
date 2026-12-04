class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.216/caelum-cli-v0.1.216-aarch64-apple-darwin.tar.gz"
  sha256 "f6a54cb79cfa0c3596eef4a0112fe94bc35a5e983ef028e642b2e896afb3ecd3"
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
