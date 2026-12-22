class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.14/conflux_1.0.14_darwin_arm64.tar.gz"
      sha256 "a6c4fa3679acc204c72ef928c93fa2b8fb8df153a771b34b93b48d0cba92400f"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.14/conflux_1.0.14_darwin_amd64.tar.gz"
      sha256 "726d7e9050a3a7a80950c7bc1e56021651fea6f143c4e6ba5e5db1f59f2ecd7c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.14/conflux_1.0.14_linux_arm64.tar.gz"
      sha256 "4e84ea3fce2a52543187bd3a82e239a66ea4aec67c33b4846172431d8a8c0fab"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.14/conflux_1.0.14_linux_amd64.tar.gz"
      sha256 "5eeb3ddd5430cdbb544c55e65da8de041cb52c8b9cd2b9d8bafdb233cdf5a63e"
    end
  end

  def install
    bin.install "conflux"
  end

  test do
    assert_equal "conflux #{version}", shell_output("#{bin}/conflux --version").strip
    assert_match "Publish GitHub releases", shell_output("#{bin}/conflux --help")
  end
end
