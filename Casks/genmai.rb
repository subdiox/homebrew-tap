cask "genmai" do
  version "2.0.3"
  sha256 "18e5409809282b4990d3660edc14cf2115c0c616108b186bb4ffac109dc649b7"

  url "https://github.com/subdiox/genmai-ime/releases/download/v#{version}/Genmai.pkg"
  name "Genmai"
  desc "Japanese input method with optional on-device AI conversion"
  homepage "https://github.com/subdiox/genmai-ime"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  pkg "Genmai.pkg"
  command_wrapper "genmai",
                  executable: "/Library/Input Methods/Genmai.app/Contents/Resources/Genmai.app/Contents/MacOS/Genmai",
                  args:       ["--cli"]

  uninstall script:  {
              executable: "/Library/Input Methods/Genmai.app/Contents/Helpers/GenmaiInputSourceTool",
              args:       ["--remove-system"],
              sudo:       true,
            },
            pkgutil: "^io\\.github\\.subdiox\\.genmai\\.pkg$"

  caveats <<~EOS
    入力メニューで「ひらがな (Genmai)」を選ぶと日本語を入力できます。
    反映されない場合はシステム設定や使用中のアプリを開き直し、それでも表示されない場合は再ログインしてください。

    AI 変換を使うには、次のコマンドでモデルをダウンロードしてください。
      genmai model install

    準備が完了すると AI 変換がオンになります。辞書変換だけならダウンロードは不要です。
  EOS
end
