class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.17/nova_1.0.17_darwin_arm64.tar.gz"
      sha256 "e8e9e58deb0428af214188649f58091df8fb8f06e6617ae38286ccdf4c2a20f6"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.17/nova_1.0.17_darwin_amd64.tar.gz"
      sha256 "27d4e763b16ac4150c86b21ec3e3f6e5a44e0451f74636689deee7aa477add66"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.17/nova_1.0.17_linux_arm64.tar.gz"
      sha256 "efaba26891172c987d5ad5a37eb558d6635725e2417e48bd0bc629cb91ab9474"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.17/nova_1.0.17_linux_amd64.tar.gz"
      sha256 "230905ceafb3da5b325cfdb9543aed024ce8d2e96312a9730b68175256c449d0"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
