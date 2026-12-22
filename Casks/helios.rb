cask "helios" do
  version "0.1.12"
  sha256 "67a352f6db67fc6daa9474beb97faf1d5ff7909c9483069265acd80093fb8a01"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
