class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.383/caelum-cli-v0.1.383-aarch64-apple-darwin.tar.gz"
  sha256 "2ad5dcf69e6727dee2620f48b25ca8555bea73cd0830cf93decc33d91d24d25c"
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
