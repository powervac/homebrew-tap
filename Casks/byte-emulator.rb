cask "byte-emulator" do
  version "1.0.0"
  sha256 "879160643482069cdb66b9bdfd11c2fa764611f8a4f5e58342d00f556684995a"

  url "https://altcom.cc/downloads/Byte-Emulator-#{version}-macOS-AppleSilicon.zip"
  name "Byte Emulator"
  desc "Emulator of the Soviet Byte and Byte-01 computers and ZX Spectrum Next"
  homepage "https://altcom.cc/byte-emulator.html"

  livecheck do
    url "https://altcom.cc/byte-emulator.html"
    regex(/Download\s+v?(\d+(?:\.\d+)+)\s+for\s+macOS/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Byte Emulator.app"

  # the app is not signed by Apple: remove the quarantine mark so that macOS opens it at once
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Byte Emulator.app"]
  end

  zap trash: [
    "~/Library/Application Support/Byte Emulator",
    "~/Library/Preferences/local.byte.emulator.plist",
    "~/Library/Saved Application State/local.byte.emulator.savedState",
  ]
end
