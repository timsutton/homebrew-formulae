cask "xaea" do
  version "0.3.0"
  sha256 "246074d8428bc7072993abbd088c61ec6c3f9af32096b3cedf5e19abde9c2252"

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
  generate_completions_from_executable "xaea", "completions"
end
