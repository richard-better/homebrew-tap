cask "menagerie" do
  version "0.2.0"
  sha256 "6179ff3d1b879a6ba58edaf3d3c80bd28c94faf34bbeaf30759853840f210a21"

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
