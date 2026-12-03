cask "tartelet" do
  version "0.12.0-holoplot.20"
  sha256 "fc3e43f89d184d4d76ae8c8003963a7599906c787601bf70ce27ce85510055e6"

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
