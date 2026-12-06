cask "faceunlock" do
  version "0.3.0"
  sha256 "a6d345805ca7702fd912bca5161d5595890b3fe893d2cbf700510ccc2fb96ae6"

  url "https://github.com/lieolon/face_unloc/releases/download/v#{version}/FaceUnlock-#{version}.dmg"
  name "FaceUnlock"
  desc "Unlock your Mac with your face using the built-in camera"
  homepage "https://github.com/lieolon/face_unloc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "FaceUnlock.app"

  uninstall quit: "com.lielon.FaceUnlock"

  zap trash: [
    "~/Library/Application Support/FaceUnlock",
    "~/Library/Preferences/com.lielon.FaceUnlock.plist",
  ]

  caveats <<~EOS
    FaceUnlock is not notarized by Apple. On first launch open
    System Settings → Privacy & Security and click "Open Anyway".

    `brew uninstall --zap` keeps the saved password and template key in the
    Keychain (service "com.lielon.FaceUnlock"); delete them in Keychain Access.
  EOS
end
