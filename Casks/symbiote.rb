cask "symbiote" do
  arch arm: "aarch64-apple-darwin", intel: "x86_64-apple-darwin"

  version "0.3.0"
  sha256 arm:   "b7337b8a0549588d76f6b786b742796418c00dd2685cba32e23f403f2bed92fd",
         intel: "9dd3d30a722df5cacee8b50ff14434afa37e1eed9d1a9e1faf7e7148cd2de211"

  url "https://github.com/AnuragAmbuj/Symbiote/releases/download/v#{version}/symbiote-#{version}-macos-#{arch}.zip"
  name "Symbiote"
  desc "Agentic terminal workspace with persistent daemon and manifest/v1 protocol"
  homepage "https://anuragambuj.github.io/Symbiote/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Symbiote.app"
  binary "#{appdir}/Symbiote.app/Contents/MacOS/sym"
  binary "#{appdir}/Symbiote.app/Contents/MacOS/symd"

  zap trash: [
    "~/.config/symbiote",
    "~/.symbiote",
  ]
end
