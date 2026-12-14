class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.265/caelum-cli-v0.1.265-aarch64-apple-darwin.tar.gz"
  sha256 "13db7fdf9100131c89edf420ebf8062d2f4608f9155f1c2f71c12cd78359c8b5"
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
