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

Allow Genmai if macOS asks to add an input source. **Save your work, log out of macOS and log back in.**
Then choose **Hiragana (Genmai)** from the input menu. If Genmai is missing, open
**System Settings → Keyboard → Input Sources → Edit…** and choose **+ → Japanese → Genmai → Add**.

If you installed the original 2.0.2 or the withdrawn 2.0.3, run `brew update` followed by
`brew reinstall --cask subdiox/tap/genmai` once to get **2.0.2 (build 5)**. Log out and back in
when Homebrew finishes.

## Optional AI conversion

After you log back in, dictionary conversion works offline. To enable AI conversion for your own account, run the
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

**Log out of macOS and log back in after updating or uninstalling.** The input menu and open apps
can keep using the previous version until you do.
