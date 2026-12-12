cask "helios" do
  version "0.1.3"
  sha256 "c794a8b483268e0afd291d21d5ebbbd25a357ac7423c8ab0336af9fda92e0aa4"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
