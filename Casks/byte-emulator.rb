cask "byte-emulator" do
  version "1.0.1"
  sha256 "d8dd630d991ae10d155891b9ebd07023716bc781f95e3f290098561f912d87d8"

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
