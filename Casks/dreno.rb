cask "dreno" do
  version "1.0.0"
  sha256 "b08139721c3c91d1f055cd5d557d25b1c91dcc84951a7de99a51184cd3d8c322"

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
