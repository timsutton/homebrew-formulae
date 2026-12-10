class Pngout < Formula
  desc "Jonathon Fowler's port of Ken Silverman's PNGOUT"
  homepage "https://www.jonof.id.au/kenutils.html"

  if OS.mac?
    url "https://www.jonof.id.au/files/kenutils/pngout-20230322-mac.zip"
    sha256 "2e3eb79345206040ae3a0d0d0ecfe9ad01d92fe5002b8a1676a65632a56840e1"
  else
    url "https://www.jonof.id.au/files/kenutils/pngout-20200115-linux-static.tar.gz"
    sha256 "7a78ea475d65a00981bf418e5dfa3b34e42d6460fb992340802873bb14b08597"
  end

  def install
    if OS.mac?
      bin.install "pngout"
    else
      arch = Hardware::CPU.arm? ? "aarch64" : "amd64"
      bin.install "#{arch}/pngout-static" => "pngout"
    end
  end

  test do
    system bin/"pngout", "-force", test_fixtures("test.png"), "out.png"
    assert_path_exists testpath/"out.png"
  end
end
# Temporary CI edit for the full formula run.
