cask "dapple" do
  version "0.9.1"
  sha256 "aad1379087d4cd929d7e6bffc97da1c8741720465f166cb40543b7af14c98ace"

  url "https://dapple-downloads.imatefx.com/releases/#{version}/dapple_#{version}_macos-aarch64.dmg"
  name "Dapple"
  desc "Fast, native image viewer"
  homepage "https://imatefx.com/dapple/"

  livecheck do
    url "https://api.imatefx.com/dapple/v1/updates/latest?platform=macos-aarch64&version=0.0.0"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Dapple.app"
  binary "#{appdir}/Dapple.app/Contents/MacOS/dapple"

  zap trash: [
    "~/Library/Application Support/com.imatefx.dapple",
    "~/Library/Application Support/dapple",
    "~/Library/Caches/com.imatefx.dapple",
    "~/Library/Logs/dapple",
  ]
end
