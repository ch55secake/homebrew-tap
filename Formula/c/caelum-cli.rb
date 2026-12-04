class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.226/caelum-cli-v0.1.226-aarch64-apple-darwin.tar.gz"
  sha256 "f82f669332096cae3ee34f10cf101e9b95134c16aaf0d0442d3a9f6f3708b9ad"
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
