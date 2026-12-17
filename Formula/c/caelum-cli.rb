class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.297/caelum-cli-v0.1.297-aarch64-apple-darwin.tar.gz"
  sha256 "db676732230bef34415480f7949006c8e42ffb58d983b8d7556cb6adec5b4a7f"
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
