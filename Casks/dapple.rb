cask "dapple" do
  version "0.9.0"
  sha256 "c00f11beb13b18aa420f3ed3ff3a47ee3b244d2738c3fea18619f77a5348f053"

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
