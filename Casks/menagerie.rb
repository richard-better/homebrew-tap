cask "menagerie" do
  version "0.5.0"
  sha256 "49b23804f34fc4fb43f16ce9f8a012966b62eacfbc5f3a397e8c81261108c954"

  url "https://github.com/richard-better/menagerie/releases/download/v#{version}/Menagerie-#{version}.zip"
  name "Menagerie"
  desc "Menu bar manager for a fleet of Nix machines"
  homepage "https://github.com/richard-better/menagerie"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Menagerie.app"

  zap trash: [
    "~/Library/Application Support/me.richardb.menagerie",
    "~/Library/Preferences/me.richardb.menagerie.plist",
  ]
end
