class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.207/caelum-cli-v0.1.207-aarch64-apple-darwin.tar.gz"
  sha256 "96729711917c255409c27f31f91b971d9e74e91d13be17ad97cfee367d57a075"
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
