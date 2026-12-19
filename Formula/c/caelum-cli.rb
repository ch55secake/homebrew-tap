class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.302/caelum-cli-v0.1.302-aarch64-apple-darwin.tar.gz"
  sha256 "92f8a0893d8e27108bffd257f8fb5ab8b70456e4f6664923a1c551947af101b4"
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
