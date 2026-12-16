cask "helios" do
  version "0.1.8"
  sha256 "b0abd277770fc7011d59eb9f66425827dfbff87239521f78e9b84b73192da858"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
