class BrewPkg < Formula
  desc "Homebrew command for building OS X packages from installed formulae"
  homepage "https://github.com/timsutton/brew-pkg"
  url "https://github.com/timsutton/brew-pkg.git", tag:      "v0.1.8",
                                                   revision: "a5566913e13011a094017a62eea50a6280445041"
  revision 1

  head "https://github.com/timsutton/brew-pkg.git", branch: "master"

  depends_on "jq" => :test
  depends_on :macos

  # This is an .rb that must be executable in order for Homebrew to
  # find it with the 'which' method, so we skip_clean
  skip_clean "bin"

  def install
    # Recent Homebrew versions expose these helpers through mixins.
    inreplace "brew-pkg.rb", "module Homebrew extend self", <<~RUBY.chomp
      module Homebrew extend self
        include Utils::Output::Mixin if defined?(Utils::Output::Mixin)
        include SystemCommand::Helpers if defined?(SystemCommand::Helpers)
    RUBY
    bin.install "brew-pkg.rb"
  end

  test do
    system "brew", "pkg", "jq"
    output_pkg = Dir.glob("*.pkg").first
    system "pkgutil", "--expand", output_pkg, "extract"
    assert_match "org.homebrew.jq", File.read("extract/PackageInfo")
    rm_rf "extract"

    # --identifier-prefix fag handling seems broken, otherwise we'd test this
    # system "brew", "pkg", "--identifier-prefix=foo.bar", "jq"
    # system "pkgutil", "--expand", output_pkg, "extract"
    # assert_match "foo.bar.jq", File.read("extract/PackageInfo")
  end
end
# Temporary CI edit for the full formula run.
