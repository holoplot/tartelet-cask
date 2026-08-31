cask "tartelet" do
  version "0.12.0-holoplot.15"
  sha256 "a96ec3b4326ba862263bc329a31a5f2be7bc2a2915a4955753f0c5887b82c6d2"

  url "https://github.com/holoplot/tartelet/releases/download/v#{version}/Tartelet.zip"
  name "Tartelet"
  desc "Manage GitHub Actions runners in virtual machines (holoplot fork)"
  homepage "https://github.com/holoplot/tartelet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  # holoplot's release builds are ad-hoc signed (not notarized); skip
  # quarantine so Gatekeeper doesn't block unattended launches on CI
  # hosts. Verify on a real host — remove if unnecessary.
  no_quarantine true

  app "Tartelet.app"

  caveats <<~EOS
    Tartelet requires Tart to manage virtual machines:
      brew install cirruslabs/cli/tart
  EOS

  zap trash: "~/Library/Preferences/dk.shape.Tartelet.plist"
end
