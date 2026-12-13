cask "helios" do
  version "0.1.7"
  sha256 "3d6ef5eca113193dc8d3068746a52d547883ca4b6a32190b1753cbca13414d0a"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
