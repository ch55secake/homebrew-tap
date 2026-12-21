class Conflux < Formula
  desc "Publish GitHub releases and track Homebrew distribution"
  homepage "https://github.com/ch55secake/conflux"
  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.12/conflux_1.0.12_darwin_arm64.tar.gz"
      sha256 "2276415c749f544a05f8a77d914b957636a5adfde22d31b747e98e939ae65cd8"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.12/conflux_1.0.12_darwin_amd64.tar.gz"
      sha256 "0ba0a6bb601176b2d5de0899a3073106f303b7c60d1f06f08e7b24aa9d63da50"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.12/conflux_1.0.12_linux_arm64.tar.gz"
      sha256 "e34b72dba34de2a05b1abd5e743cfd0f169911c00679857b96d75425bcb125b3"
    else
      url "https://github.com/ch55secake/conflux/releases/download/v1.0.12/conflux_1.0.12_linux_amd64.tar.gz"
      sha256 "35e90af931247742826375cbb84a5edb199a4dbf6741ee44bb5b0c7eaf300ea8"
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
