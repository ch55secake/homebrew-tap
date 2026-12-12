cask "helios" do
  version "0.1.5"
  sha256 "24d1a93b3211ed3e7771ba208cf886794651346137de44d5a45c991d26435863"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
