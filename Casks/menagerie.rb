cask "menagerie" do
  version "0.1.0"
  sha256 "1ef7d86c664d96bd05b65f36ca0dbbe2b51f03de08141015c729ff6a1efcdc6e"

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
