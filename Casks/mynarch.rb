cask "mynarch" do
  version "0.8.2"
  sha256 "df7f4701be2be69ff6d69d071bb31547bce01b8e55a6012d2139c240240d9b4f"

  url "https://download.fgalabs.com/mynarch/Mynarch-#{version}-arm64.dmg"
  name "Mynarch"
  desc "Private financial analysis for personal and business finances"
  homepage "https://mynarch.fgalabs.com/"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Mynarch.app"

  # Never add the ledger folder (~/Mynarch, or wherever mynarch.dataPath points) here:
  # it holds the user's encrypted financial data and backups, and zap must not delete it.
  zap trash: [
    "~/.mynarch",
    "~/.mynarch-shared",
    "~/Library/Application Support/Mynarch",
    "~/Library/Caches/com.fgalabs.mynarch",
    "~/Library/Caches/com.fgalabs.mynarch.ShipIt",
    "~/Library/Caches/Mynarch",
    "~/Library/HTTPStorages/com.fgalabs.mynarch",
    "~/Library/Preferences/com.fgalabs.mynarch.plist",
    "~/Library/Saved Application State/com.fgalabs.mynarch.savedState",
  ]

  caveats <<~EOS
    Your ledger lives in ~/Mynarch (or the folder set in mynarch.dataPath).
    `brew uninstall --zap mynarch` removes the app's settings and caches but never that folder,
    and the "Mynarch Safe Storage" item stays in your login keychain.
  EOS
end
