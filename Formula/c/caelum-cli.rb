class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.381/caelum-cli-v0.1.381-aarch64-apple-darwin.tar.gz"
  sha256 "da4365e9f570f1d47d63d9f938b0b97a025dbf24b0ab9e0623a449d8b23ba684"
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
