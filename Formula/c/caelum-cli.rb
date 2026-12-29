class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.411/caelum-cli-v0.1.411-aarch64-apple-darwin.tar.gz"
  sha256 "0676df5ceeef9de40d4c74d9184011972dc99b748e6dc5b53c3307022ae1e470"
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
