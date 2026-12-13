class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.14/nova_1.0.14_darwin_arm64.tar.gz"
      sha256 "479ccf28e343d053664881dc218cf0efcdc58c25549498d23cddd41a423ae075"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.14/nova_1.0.14_darwin_amd64.tar.gz"
      sha256 "d28b23a4c12e188e8db773e0a510b751d696abb051ce88e4cc00e6bac5652d04"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.14/nova_1.0.14_linux_arm64.tar.gz"
      sha256 "3a3e0055eeb5f3778d218fc250f814bae82ac9b35efc136b44ccf08e5e71eda8"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.14/nova_1.0.14_linux_amd64.tar.gz"
      sha256 "112b0662b76863e54705797880eca5f60c163066534ca967ecafc6350d7d0081"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
