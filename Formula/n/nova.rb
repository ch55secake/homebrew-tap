class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.10/nova_1.0.10_darwin_arm64.tar.gz"
      sha256 "7e9310e375af6ce0be7f48a69747264288802f623ea08d9430015627e43ee9de"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.10/nova_1.0.10_darwin_amd64.tar.gz"
      sha256 "65426e7859216bf630c6d4a69d6436a1606fcbbae0111709e041c64312cf40d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.10/nova_1.0.10_linux_arm64.tar.gz"
      sha256 "4bcee2120cb9d0e2e462263748597f0053c77a38891e72bf1267507aea7db6c7"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.10/nova_1.0.10_linux_amd64.tar.gz"
      sha256 "91670d269e74cb0baa1b18e20455f0ae34e111c96fe25822f588d68f80a7be00"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
