cask "jot" do
  version "0.5.2"
  sha256 "6f49755bb0b25e49b4bc9fea718d34f822c7cde5edf567413b84e5b358a17e7e"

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
