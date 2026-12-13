class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.11/nova_1.0.11_darwin_arm64.tar.gz"
      sha256 "993e9cad78f9bbb92e85f4970aa6b5b1a310118af4b5563d41ed151fdc574463"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.11/nova_1.0.11_darwin_amd64.tar.gz"
      sha256 "83e5186fb44cc780ce4fcc443d0b9ecf55c07016cf34ec3c3f71eb952a23af1c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.11/nova_1.0.11_linux_arm64.tar.gz"
      sha256 "fd33166458e4cc8057116e56f3583189704925b26ce436dbdfb0e5981ac56ea9"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.11/nova_1.0.11_linux_amd64.tar.gz"
      sha256 "5fdbfe8cd02fbe4b9247da447e18056f639e6fa882530e79a98c58ad1b568861"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
