cask "helios" do
  version "0.1.6"
  sha256 "4ff403836a8ad6955265f415c9a5824711680b3d924c47beb2af681988755c91"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
