class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.3/nova_1.0.3_darwin_arm64.tar.gz"
      sha256 "a9185fa1fb5c4b9749c0117556f233e38591b92d40b61929db7b609d3f785e90"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.3/nova_1.0.3_darwin_amd64.tar.gz"
      sha256 "f8607aadc575c3af68810e40fcd60d45027ec75581b5b8b31a1041faa2ca3764"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.3/nova_1.0.3_linux_arm64.tar.gz"
      sha256 "fbe6cfad0a16a900c2f2a261f8cdd97f7905b8b56c0bbaad5e9852936c3c474b"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.3/nova_1.0.3_linux_amd64.tar.gz"
      sha256 "36bfd69500ab87de785f38f9f39e358b67b795b55de0a6110dada50edb65eaa7"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
