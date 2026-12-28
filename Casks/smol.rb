# The cask for the jansim/homebrew-tools tap, which serves it as
# `brew install --cask jansim/tools/smol`.
# It always installs the latest GitHub release, so it needs no update per
# release; `brew upgrade --greedy` picks up new ones.
cask "smol" do
  version :latest
  sha256 :no_check

  url "https://github.com/jansim/smol/releases/latest/download/smol.zip"
  name "smol"
  desc "Compressor for videos, audio, images and PDFs"
  homepage "https://github.com/jansim/smol"

  depends_on macos: :sonoma

  app "smol.app"
  binary "#{appdir}/smol.app/Contents/Resources/smol"

  # The app is only ad-hoc signed, not notarized, so Gatekeeper would refuse
  # to open it, and the command-line tool inside it, while they carry the
  # quarantine flag.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/smol.app"]
  end

  zap trash: [
    "~/Library/Preferences/io.simson.smol.plist",
    "~/Library/Saved Application State/io.simson.smol.savedState",
  ]

  # ffmpeg is optional, which casks can't declare as a dependency: smol finds
  # an installed one by itself, and says how to install it when it's needed.
  caveats <<~EOS
    smol compresses images and PDFs on its own. For videos and audio it uses
    ffmpeg, which this cask doesn't install. If you don't have it yet:
      brew install ffmpeg
  EOS
end
