cask "helios" do
  version "0.1.1"
  sha256 "29812e05f95f4ff0f3f3e1470f21c26969320d515742cfe7202c3170be2418d9"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
