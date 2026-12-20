cask "uttr" do
  version "0.8.1"
  sha256 "7ab858ef2bde4cbaff444d4e2fa631ab8becfd0b731e373b9d492a5644c5c74c"

  url "https://github.com/ShishirAravindan/uttr/releases/download/v#{version}/uttr.zip"
  name "Uttr"
  desc "Speech-to-text utility powered by Parakeet on the Neural Engine"
  homepage "https://github.com/ShishirAravindan/uttr"

  auto_updates true
  depends_on macos: :sonoma

  app "uttr.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/uttr.app"],
        must_succeed:   false,
        writable_paths: ["{{appdir}}/uttr.app"]
  end

  uninstall quit: "io.github.Rakk301.uttr"

  zap trash: [
    "~/Library/Application Support/uttr",
    "~/Library/Caches/io.github.Rakk301.uttr",
    "~/Library/HTTPStorages/io.github.Rakk301.uttr",
    "~/Library/Logs/uttr",
    "~/Library/Preferences/io.github.Rakk301.uttr.plist",
    "~/Library/Saved Application State/io.github.Rakk301.uttr.savedState",
  ]

  caveats <<~EOS
    Homebrew removed the macOS quarantine flag from uttr.app, so it
    should open without the Open Anyway step. If macOS still blocks it,
    allow it in:
      System Settings → Privacy & Security → Open Anyway

    Grant these permissions when prompted:
      - Microphone access (for speech recording)
      - Accessibility access (for global hotkey and paste-at-cursor)

    Upgrading or uninstalling quits uttr first. Reopen it from
    Applications after `brew upgrade`.

    `brew uninstall --zap` keeps two things:
      - The speech model (~600 MB), which other FluidAudio apps can share:
          ~/Library/Application Support/FluidAudio/Models
      - Your transcription history:
          ~/Documents/History/transcription_history.json
    Delete them yourself if you no longer need them.
  EOS
end
