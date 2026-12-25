cask "margin" do
  version "1.0.0"
  sha256 "65891a352c2dabd4aabafe98c04e2ee59ad5798dc433cde38c10a72b5cb3d243"

  url "https://github.com/furkanakkurt/margin/releases/download/v#{version}/Margin-#{version}.dmg"
  name "Margin"
  desc "Floating Markdown editor that opens over fullscreen apps"
  homepage "https://github.com/furkanakkurt/margin"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Margin.app"

  uninstall quit: "local.margin.editor"

  zap trash: "~/Library/Containers/local.margin.editor"

  caveats <<~EOS
    Margin has no Apple Developer ID signature, so macOS blocks the first start.
    Open Margin once, then click "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
