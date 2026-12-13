class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.8/nova_1.0.8_darwin_arm64.tar.gz"
      sha256 "ba6b5de6af38a538bd10a8708f0224ff56ce418896a35b4505c67c91c1d267ef"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.8/nova_1.0.8_darwin_amd64.tar.gz"
      sha256 "a94581c2e6a2f7346591cc8dba16b6b3790263b4690c32fbc63a8fb8f80be888"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.8/nova_1.0.8_linux_arm64.tar.gz"
      sha256 "fabba8da030623d5b0d59a4584327dd02318265a02545dfc0521aa04735de09e"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.8/nova_1.0.8_linux_amd64.tar.gz"
      sha256 "ad947f7f8548c55ba8f674ce20a7c8a5cd6d0000239146fbae77330a981bccdf"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
