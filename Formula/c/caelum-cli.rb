class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.301/caelum-cli-v0.1.301-aarch64-apple-darwin.tar.gz"
  sha256 "10e9a51dc856dfbd1837988b4a0017ecd74aaca0d7fcaa9cc8e487a701778805"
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
