class Speedwagon < Formula
  desc "Download iOS/tvOS/watchOS simulators without Xcode"
  homepage "https://github.com/timsutton/speedwagon"
  if OS.mac?
    url "https://github.com/timsutton/speedwagon/releases/download/v0.2.0/speedwagon_0.2.0_darwin_all.zip"
    sha256 "60b2450a4067d6d33fa1821dd26f98a2ab63612d379a23667f1387dbc472c026"
  elsif Hardware::CPU.arm?
    url "https://github.com/timsutton/speedwagon/releases/download/v0.2.0/speedwagon_0.2.0_linux_arm64.tar.gz"
    sha256 "bbec55e92ec3ac9f1dbedde9d1ad0866f04ce4606f6aff1dee1527e748b83446"
  else
    url "https://github.com/timsutton/speedwagon/releases/download/v0.2.0/speedwagon_0.2.0_linux_amd64.tar.gz"
    sha256 "5e48bcee0449e7a1be9835f069e699fe268eeee540e9e7fe397aa004466d853e"
  end
  license "MIT"

  head do
    url "https://github.com/timsutton/speedwagon.git", branch: "main"
    depends_on "go" => :build
  end

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w")
    else
      bin.install "speedwagon"
    end
    generate_completions_from_executable(bin/"speedwagon", "completion")
  end

  test do
    assert_match "List available simulators", shell_output("#{bin}/speedwagon --help")
    assert_match version.to_s, shell_output("#{bin}/speedwagon version") unless build.head?
  end
end
# Temporary CI edit for the full formula run.
