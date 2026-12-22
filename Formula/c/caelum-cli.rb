class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.348/caelum-cli-v0.1.348-aarch64-apple-darwin.tar.gz"
  sha256 "fa506e6c633a984432d270a99d12c1e42899d46e2533cf084720951c521645d6"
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
