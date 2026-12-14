class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.271/caelum-cli-v0.1.271-aarch64-apple-darwin.tar.gz"
  sha256 "11f005b5ea8590df13172a8f81598df08437147020e87974b0bb121bbbe68307"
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
