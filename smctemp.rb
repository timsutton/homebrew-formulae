class Smctemp < Formula
  desc "CLI tool to print CPU and GPU temperature of macOS"
  homepage "https://github.com/narugit/smctemp"
  url "https://github.com/narugit/smctemp/archive/refs/tags/0.5.0.tar.gz"
  sha256 "a4e47ce683989eb4e0ad5fd5622c3c71bba7c14a1739d4f28618928b0c3dbdc0"
  license "GPL-2.0-only"
  head "https://github.com/narugit/smctemp.git", branch: "main"

  depends_on :macos

  def install
    Dir.chdir buildpath do
      system "make", "smctemp"
      bin.install "./smctemp"
    end
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/smctemp -v").strip
    # Virtual machines do not expose the physical SMC temperature sensors.
    unless Hardware::CPU.virtualized?
      current_temp = shell_output("#{bin}/smctemp -c").to_f
      assert_operator current_temp, :>, 20
      assert_operator current_temp, :<, 100
    end
  end
end
# Temporary CI edit for the full formula run.
