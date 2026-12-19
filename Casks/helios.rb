cask "helios" do
  version "0.1.9"
  sha256 "200cd5bd33bcafd4926fd8bfc512d4ad7f3c669b085748ad3c258a80e47eb9ea"

  url "https://github.com/ch55secake/helios/releases/download/v#{version}/Helios-v#{version}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
