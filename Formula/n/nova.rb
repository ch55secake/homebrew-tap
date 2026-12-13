class Nova < Formula
  desc "Distributed build engine for personal compute fleets"
  homepage "https://github.com/ch55secake/nova"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.12/nova_1.0.12_darwin_arm64.tar.gz"
      sha256 "19f24fd13ad77b574ef1e136b12c1284fde412188c194b813508fc5158823758"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.12/nova_1.0.12_darwin_amd64.tar.gz"
      sha256 "a608d38024db9aa37f87f51ce64235e53dba0d5b95767dc8a571ae8a69196a63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ch55secake/nova/releases/download/v1.0.12/nova_1.0.12_linux_arm64.tar.gz"
      sha256 "a27cd05b8e7e99f2de46e41052488756f05906db1262f8f692705f760f5f5c93"
    else
      url "https://github.com/ch55secake/nova/releases/download/v1.0.12/nova_1.0.12_linux_amd64.tar.gz"
      sha256 "4bebd6c628ffe13933652dd118adfaa441591ee0ed135170348cdf1f904666a2"
    end
  end

  def install
    bin.install "nova"
  end

  test do
    assert_equal "nova #{version}", shell_output("#{bin}/nova --version").strip
  end
end
