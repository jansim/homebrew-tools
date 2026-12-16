# The cask for the jansim/homebrew-tools tap, which serves it as
# `brew install --cask jansim/tools/tailor-cv`.
# It always installs the latest GitHub release, so it needs no update per
# release; `brew upgrade --greedy` picks up new ones.
cask "tailor-cv" do
  version :latest
  sha256 :no_check

  url "https://github.com/jansim/tailor-cv/releases/latest/download/Tailor.zip"
  name "Tailor"
  desc "Tailors a Typst CV to each application, in several languages"
  homepage "https://github.com/jansim/tailor-cv"

  # Tailor renders with an installed Typst and keeps versions with git rather
  # than bundled ones.
  depends_on formula: "git"
  depends_on formula: "typst"
  depends_on macos: :sonoma

  app "Tailor.app"
  binary "#{appdir}/Tailor.app/Contents/Resources/tailor"

  # The app is only ad-hoc signed, not notarized, so Gatekeeper would refuse
  # to open it, and the command-line tool inside it, while they carry the
  # quarantine flag.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tailor.app"]
  end

  zap trash: [
    "~/Library/Preferences/io.simson.tailor.plist",
    "~/Library/Saved Application State/io.simson.tailor.savedState",
  ]
end
