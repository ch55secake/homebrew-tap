class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.243/caelum-cli-v0.1.243-aarch64-apple-darwin.tar.gz"
  sha256 "e76fc94b1cfca6347874b7b2f2fc35cdaed5ec04b7634ac877d7efd3a0022a72"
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
