cask "menagerie" do
  version "0.3.0"
  sha256 "ea6be2e6f13da24355ca0829256a20eaef49e4dcfb4442a9f6f5d7ff37b76ebf"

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
