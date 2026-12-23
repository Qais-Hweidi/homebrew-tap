cask "mool" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "ed1225614e8e7540a4d614ecccb11f1a85222c852257922def4e8074c83fa7d6",
         intel: "62844632bf9b26c161dfe11a28ba3a3069b87f7f8e323d0ad607bc79f5ea132f"

  url "https://github.com/Qais-Hweidi/mool/releases/download/v#{version}/Mool-#{version}-#{arch}.dmg"
  name "Mool"
  desc "Screen and camera recorder with optional YouTube uploads"
  homepage "https://mool.qaishweidi.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Mool.app"

  zap trash: [
    "~/Library/Caches/com.hweidiqais.mool",
    "~/Library/HTTPStorages/com.hweidiqais.mool",
    "~/Library/Logs/Mool",
    "~/Library/Preferences/com.hweidiqais.mool.plist",
  ]

  caveats <<~EOS
    Requires macOS 15.2 or later.
    Mool is not notarized by Apple. The first time you open it, macOS will block it.
    Go to System Settings → Privacy & Security and click "Open Anyway".
  EOS
end
