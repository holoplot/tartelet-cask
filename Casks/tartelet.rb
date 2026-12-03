cask "tartelet" do
  version "0.12.0-holoplot.22"
  sha256 "efae90043e1712590e024007bf04cf77deae585e4498002518e1f02e27633d91"

  url "https://github.com/holoplot/tartelet/releases/download/v#{version}/Tartelet.zip"
  name "Tartelet"
  desc "Manage GitHub Actions runners in virtual machines (holoplot fork)"
  homepage "https://github.com/holoplot/tartelet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tartelet.app"

  zap trash: "~/Library/Preferences/dk.shape.Tartelet.plist"

  caveats <<~EOS
    Tartelet requires Tart to manage virtual machines:
      brew install cirruslabs/cli/tart
  EOS
end
