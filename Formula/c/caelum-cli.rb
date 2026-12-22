class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.357/caelum-cli-v0.1.357-aarch64-apple-darwin.tar.gz"
  sha256 "4039cff407ea169fb754f8febd0423e3c8cc767472538940df75e7cf514dca8c"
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
