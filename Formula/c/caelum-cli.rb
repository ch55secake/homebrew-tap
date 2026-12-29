class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.412/caelum-cli-v0.1.412-aarch64-apple-darwin.tar.gz"
  sha256 "93151643e558b7e3a43978b1ee55c084b2f2bb42eb287014b4e2a6c09229811a"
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
