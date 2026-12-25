cask "margin" do
  version "1.1.1"
  sha256 "3e2b101f16b64713a29e23cff6b88f3d6bb1e3b6fa8d5992ed2829e30652d29c"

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
