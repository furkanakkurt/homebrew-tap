cask "margin" do
  version "1.1.2"
  sha256 "16ae4561932f64a5b1437211b1678ca5dfb0bc8571e3f23e4bbb57caa348f04c"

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
