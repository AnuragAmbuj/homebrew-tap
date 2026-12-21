cask "symbiote" do
  arch arm: "aarch64-apple-darwin", intel: "x86_64-apple-darwin"

  version "0.3.0"
  sha256 arm:   "cd7c0a2c3f904982b11787fdf8fc24684c5cd98f25f521bdeb1102676fc67867",
         intel: "63896ad5d2b63858ba1ee159642bc20350887767f84fed85091df319416ab9fe"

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

  caveats <<~EOS
    Symbiote is ad-hoc signed but not yet notarized with an Apple Developer ID.
    On first launch, macOS may prompt you to allow it in System Settings → Privacy & Security → Open Anyway.
  EOS
end
