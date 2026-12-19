class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.315/caelum-cli-v0.1.315-aarch64-apple-darwin.tar.gz"
  sha256 "48159629a8bf4a192f900f57cf043b46e529fbede08e7dc8a4b87083cb6b9361"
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
