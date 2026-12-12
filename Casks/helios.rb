cask "helios" do
  version "0.1.4"
  sha256 "3a35f0590dbd5df7e868488d311e72afd92da2e8dcd2f5e995fba3deef127fee"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
