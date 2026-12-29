[![hombrew tap timsutton][homebrew_tap_badge]][homebrew_tap_url]

My Homebrew formulae tap. Add with the following command:

`brew tap timsutton/formulae`

## Publishing bottles

Pull requests that change `xaea.rb` build bottles for macOS (Apple silicon) and Linux. Once the checks pass, run the [Publish bottles](https://github.com/timsutton/homebrew-formulae/actions/workflows/publish.yml) workflow with the pull request number instead of merging. It uploads the bottles to this repository's releases and pushes the changes to `master`. Merge all other pull requests as usual.

[homebrew_tap_badge]: https://img.shields.io/badge/brew%20tap-timsutton/formulae-orange?style=flat-square&logo=Homebrew&color=FBB040
[homebrew_tap_url]: https://github.com/timsutton/homebrew-formulae
