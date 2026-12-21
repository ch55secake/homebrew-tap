cask "helios" do
  version "0.1.10"
  sha256 "ff588190b56f64a5126a633072fcdfb87f8da6d804266739febf17e3d314763b"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
