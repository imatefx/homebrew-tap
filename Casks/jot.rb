cask "jot" do
  version "0.3.6"
  sha256 "263acc31e968bc0236c843a1ab0900782f9e96fef80192e8590e10105d7e71ba"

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
