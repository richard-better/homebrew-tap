cask "menagerie" do
  version "0.4.0"
  sha256 "3df2c1db65cfb581e2b0dbf645093b2aa800b1ce5b07abaf2718c82d7b3177ac"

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
