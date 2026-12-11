cask "robine" do
  version :latest
  sha256 :no_check

  url "https://dl.bailleul.dev/current/robine-macos.dmg"
  name "Robine"
  desc "Personal assistant"
  homepage "https://github.com/bailleul-dev/homebrew-tap"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Robine.app"

  zap trash: [
    "~/Library/Application Support/fr.robine.soul.desktop",
    "~/Library/Caches/fr.robine.soul.desktop",
    "~/Library/WebKit/fr.robine.soul.desktop",
  ]
end
