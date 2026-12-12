cask "helios" do
  version "0.1.0"
  sha256 "8a391076f38045ca21cda43564676d4c38da51d3765fb4f27d64b9116c73af6d"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
