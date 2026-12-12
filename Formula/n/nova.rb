class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v#{version}/nova_#{version}_darwin_arm64.tar.gz"
      sha256 "e4acc871b031ba7e9507d35c44488b2d58f1230240cb939123aac3d0a7f27fda"
    else
      url "https://github.com/ch55secake/nova/releases/download/v#{version}/nova_#{version}_darwin_amd64.tar.gz"
      sha256 "e2eaefdbf4dee5350f63be73a9f2ff81aee5a1d047ca1e47c774230529ecff70"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v#{version}/nova_#{version}_linux_arm64.tar.gz"
      sha256 "657cd5c4f27920deaabf98bbe4343d67ea3716716cf27e1ef09db3175537666f"
    else
      url "https://github.com/ch55secake/nova/releases/download/v#{version}/nova_#{version}_linux_amd64.tar.gz"
      sha256 "4977a6d17ced09b4c71a33eefba98d223d910915c7719c96cc2729f3346fad15"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
