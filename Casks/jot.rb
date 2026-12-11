cask "jot" do
  version "0.3.3"
  sha256 "a721a61ced511b4e7278eb3397c10db9d0688e5fef69b142342b7dd6c8b54ea1"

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
