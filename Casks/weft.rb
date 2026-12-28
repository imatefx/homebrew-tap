cask "weft" do
  version "1.0.2"
  sha256 "0eec340519f75151b65c30ece32295605a0e258c42d211f430921b366d4099a5"

  url "https://downloads.weft-editor.com/releases/#{version}/weft_#{version}_macos-aarch64.dmg"
  name "Weft"
  desc "Viewer for JSON, CSV, YAML and TOML files of any size"
  homepage "https://weft-editor.com/"

  livecheck do
    url "https://api.weft-editor.com/v1/updates/latest?platform=macos-aarch64&version=0.0.0"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Weft.app"
  binary "#{appdir}/Weft.app/Contents/MacOS/weft"

  zap trash: [
    "~/Library/Application Support/com.imatefx.weft",
    "~/Library/Application Support/weft",
    "~/Library/Caches/com.imatefx.weft",
    "~/Library/Logs/weft",
  ]
end
