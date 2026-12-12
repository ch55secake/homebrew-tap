cask "helios" do
  version "0.1.2"
  sha256 "f03551f369e475b6553c06706dffbcfef23c939ed3f5732c2d0ae7e2179bfb7d"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
