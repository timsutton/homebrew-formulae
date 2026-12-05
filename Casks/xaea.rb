cask "xaea" do
  version "0.2.2"
  sha256 "45e55bd72d220f3d33b43ba2c3409738420c417b462e16348e428deb504449dd"

  url "https://github.com/timsutton/xaea/releases/download/v#{version}/xaea_#{version}_darwin_universal.tar.gz"
  name "xaea"
  desc "Extract Xcode AEA archives fast"
  homepage "https://github.com/timsutton/xaea"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  binary "xaea"
  generate_completions_from_executable "bin/xaea", "completions"
end
