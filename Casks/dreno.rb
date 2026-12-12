cask "dreno" do
  version "1.0.1"
  sha256 "e52c676dfdbfa37329c2dbd551ca5d0dba81c6de00c3408061f9d873ac6cebad"

  url "https://dreno.app/downloads/Dreno-#{version}.dmg"
  name "Dreno"
  desc "3.2 MB native Apple Silicon Mac storage cleaner with Trash-first safety"
  homepage "https://dreno.app/"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Dreno.app"

  zap trash: [
    "~/Library/Application Support/Dreno",
    "~/Library/Caches/app.dreno.desktop",
    "~/Library/Preferences/app.dreno.desktop.plist",
  ]
end
