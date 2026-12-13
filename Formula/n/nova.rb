class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.16/nova_1.0.16_darwin_arm64.tar.gz"
      sha256 "6adbc6a005dcd00d737fb04306de40398275a33b67f2ddbb5cb252b99f8baacc"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.16/nova_1.0.16_darwin_amd64.tar.gz"
      sha256 "310c244019c53047c92b2a98e9b550defcf25346a5feef2b7ec944753191f0e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.16/nova_1.0.16_linux_arm64.tar.gz"
      sha256 "bd9da7df0b5c8ffcbc2349278e768a446d4eb25bf2aaabf7626d4243bd89a77d"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.16/nova_1.0.16_linux_amd64.tar.gz"
      sha256 "dd098b4eea9ca7e0736ecefeddcf766ee6da7f62c2b880d751359b63713639c1"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
