class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.334/caelum-cli-v0.1.334-aarch64-apple-darwin.tar.gz"
  sha256 "4d37a5e3a59eb164d536a7e4e27894c5398e96ccc18310f04aa76d6595812cf1"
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
