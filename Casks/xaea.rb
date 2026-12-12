cask "xaea" do
  version "0.3.1"
  sha256 "5cb53d384ba087ffba46896dd14bcf4698f41aaa9bc2c70f0c77b80114ece296"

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
