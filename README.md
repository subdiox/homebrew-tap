# Homebrew tap for Genmai

[Genmai](https://github.com/subdiox/genmai-ime) is a Japanese input method for macOS. It requires
an Apple silicon Mac with macOS 15 or later.

## Install

```sh
brew install --cask subdiox/tap/genmai
```

Homebrew installs the signed and notarized package for all users and may ask for your administrator
password. If you want to install Genmai for your account only, download
[Genmai.pkg](https://github.com/subdiox/genmai-ime/releases/latest/download/Genmai.pkg)
and choose **Install for me only**.

Choose **Hiragana (Genmai)** from the input menu. If Genmai is missing, open
**System Settings → Keyboard → Input Sources → Edit…** and choose **+ → Japanese → Genmai → Add**.

## Optional AI conversion

Dictionary conversion works immediately. To enable AI conversion for your own account, run the
following command without `sudo`. Setup can take over a minute.

```sh
genmai model install
```

## Update or uninstall

| Action | Command |
| --- | --- |
| Update | `brew upgrade --cask genmai` |
| Uninstall | `brew uninstall --cask genmai` |

Genmai Settings shows these commands with a Copy button. Uninstalling with Homebrew keeps your
settings, user dictionary, learning data and model files.

Homebrew requests administrator access when needed. If System Settings or another app still shows
the old input sources after installation or removal, quit and reopen that app. If the list is still
out of date, log out and back in.
