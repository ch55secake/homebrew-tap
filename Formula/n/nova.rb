class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.7/nova_1.0.7_darwin_arm64.tar.gz"
      sha256 "e2c039f914c4e73416a8c8fb933edcc1b63d26ac83dfd779a93ada9bfa0809ba"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.7/nova_1.0.7_darwin_amd64.tar.gz"
      sha256 "650d180b41e18f0d782df453de6446a045303c07fd16656e5e6612ddcb2670be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.7/nova_1.0.7_linux_arm64.tar.gz"
      sha256 "f78f77f5584fedaa501d20d7aa39ac9cf7454b42731ea8c942a29b9f6502c9c4"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.7/nova_1.0.7_linux_amd64.tar.gz"
      sha256 "a8037e4ddd4103eeed196e74a2a0fd000de8c3e4b7b0a7703229ccaffcfb5a2f"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
