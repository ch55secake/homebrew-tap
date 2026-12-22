class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.350/caelum-cli-v0.1.350-aarch64-apple-darwin.tar.gz"
  sha256 "717f72d21211673db8ba07458f45d3831e2f45d864aa294c5b33a69da2fc73a7"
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
