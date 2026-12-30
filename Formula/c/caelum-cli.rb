class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.422/caelum-cli-v0.1.422-aarch64-apple-darwin.tar.gz"
  sha256 "f24e2205ce10d62e46399c14e45b5a6f4ea330e29c7e70ef3bdcdd816c03a526"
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
