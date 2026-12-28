cask "margin" do
  version "1.1.3"
  sha256 "fedf087721569abc530887b087a4ad751b4413130bfe09296e63dcca88afbfbe"

  url "https://github.com/furkanakkurt/margin/releases/download/v#{version}/Margin-#{version}.dmg"
  name "Margin"
  desc "Floating Markdown editor that opens over fullscreen apps"
  homepage "https://github.com/furkanakkurt/margin"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Margin.app"

  uninstall quit: "local.margin.editor"

  zap trash: "~/Library/Containers/local.margin.editor"
end
