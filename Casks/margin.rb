cask "margin" do
  version "1.1.0"
  sha256 "fdf5825a2a3d97c17f9c881e979343e3018a975c27d14f4e4d0fcd14f1c4bc54"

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
