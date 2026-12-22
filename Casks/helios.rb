cask "helios" do
  version "0.1.11"
  sha256 "34a1d3c0f76b1cfafa7fa0342bd8d0c7bcc67e35cb3145a34b307c0f8f319502"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
