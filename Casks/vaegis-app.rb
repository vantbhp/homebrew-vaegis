cask "vaegis-app" do
  arch arm: "aarch64-apple-darwin", intel: "x86_64-apple-darwin"

  version "1.1.2"
  sha256 arm:   "dd6ce5e7fe4b87e5dab9c8056c0ccdd955fdc5c7559a1360694cce622f1cf15b",
         intel: "f28e3ec179ad006e36b9c1847f7efb9592ee71cc4b3db9851694e598cedb40e3"

  url "https://github.com/vantbhp/vaegis/releases/download/v#{version}/VAegis-v#{version}-#{arch}.dmg",
      verified: "github.com/vantbhp/vaegis/"
  name "VAegis"
  desc "Sovereign air-gapped security appliance desktop app (Tauri v2, Read-Only)"
  homepage "https://v-aegis.com"

  depends_on macos: ">= :ventura"

  app "VAegis.app"

  zap trash: [
    "~/Library/Application Support/com.vaegis.desktop",
    "~/Library/Caches/com.vaegis.desktop",
    "~/Library/Preferences/com.vaegis.desktop.plist",
    "~/Library/Saved Application State/com.vaegis.desktop.savedState",
  ]

  caveats <<~EOS
    VAegis Desktop (#{version}) is distributed as an UNSIGNED Community Preview build
    (not yet notarized with an Apple Developer ID certificate).

    Before opening, verify the downloaded DMG against the signed SHA256SUMS-desktop
    manifest (and SHA256SUMS-desktop.sig / SHA256SUMS-desktop.sigstore.json) from
    GitHub Releases:

      shasum -a 256 -c SHA256SUMS-desktop --ignore-missing

    Then, if macOS Gatekeeper reports that VAegis.app is from an unidentified developer,
    remove the quarantine attribute before opening:

      xattr -dr com.apple.quarantine /Applications/VAegis.app

    Prefer a verifiable local build directly from source (Strata-style build-from-git)?
      git clone https://github.com/vantbhp/vaegis.git
      cd vaegis/apps/vaegis-desktop
      pnpm install --frozen-lockfile
      pnpm exec tauri build --bundles dmg
  EOS
end
