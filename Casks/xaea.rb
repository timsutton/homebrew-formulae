cask "xaea" do
  version "0.3.2"
  sha256 "dbb6f46b389db5a84066835a0e64b2b9c09479436e07b6663ab067c5e42736d9"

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
