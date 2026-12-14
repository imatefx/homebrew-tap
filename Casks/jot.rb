cask "jot" do
  version "0.4.1"
  sha256 "1fab9322389402dff1c725ef5bbae6f5b1293e894c5f3bc869f70181ac315a72"

  url "https://downloads.jot-editor.com/releases/#{version}/jot_#{version}_macos-aarch64.dmg"
  name "Jot"
  desc "Markdown and text editor that organises your folders without writing to them"
  homepage "https://jot-editor.com/"

  livecheck do
    url "https://api.jot-editor.com/v1/updates/latest?platform=macos-aarch64&version=0.0.0"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Jot.app"

  zap trash: [
    "~/Library/Application Support/com.imatefx.jot",
    "~/Library/Application Support/jot",
    "~/Library/Caches/com.imatefx.jot",
    "~/Library/Logs/jot",
  ]
end
