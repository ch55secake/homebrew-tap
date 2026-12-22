class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.355/caelum-cli-v0.1.355-aarch64-apple-darwin.tar.gz"
  sha256 "9ce5d4607e791ef716731fe16e463c2c632ffbbaedf26eaa2c87b42d9453b120"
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
