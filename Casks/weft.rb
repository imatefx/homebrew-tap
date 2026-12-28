cask "weft" do
  version "1.0.1"
  sha256 "eb20495420515a010eddff14e4e855fcdb3b08fce1a4c06089f7a2ce0e6e8d49"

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
