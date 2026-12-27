cask "genmai" do
  version "2.0.2"
  sha256 "17ba71b8199b66b703d920f463358de2f115f5b3d0efb328386aceec6dcc4051"

  url "https://github.com/subdiox/genmai-ime/releases/download/v#{version}/Genmai.pkg?build=5"
  name "Genmai"
  desc "Japanese input method with optional on-device AI conversion"
  homepage "https://github.com/subdiox/genmai-ime"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  pkg "Genmai.pkg"
  command_wrapper "genmai",
                  executable: "/Library/Input Methods/Genmai.app/Contents/Resources/Genmai.app/Contents/MacOS/Genmai",
                  args:       ["--cli"]

  uninstall pkgutil: "^io\\.github\\.subdiox\\.genmai\\.pkg$"

  uninstall_postflight_steps do
    warn "When Homebrew finishes, log out of macOS and log back in to refresh the input menu."
  end

  caveats <<~EOS
    Log out of macOS and log back in to finish installing Genmai.
    Then choose Hiragana (Genmai) from the input menu.

    To enable optional AI conversion, run this command without sudo after logging back in:
      genmai model install

    Setup can take over a minute. Dictionary conversion works without the model.
  EOS
end
