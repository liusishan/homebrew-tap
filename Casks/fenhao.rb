cask "fenhao" do
  version "1.7.0"
  sha256 "6bb28178652616a10c0f7052b1343479cc63ddeb7f255e58a57ef5752609eb5b"

  url "https://fenhao.app/releases/Fenhao-#{version}-universal.dmg"
  name "分号"
  name "Fenhao"
  desc "Native macOS WeChat 4.x multi-account manager with isolated sandbox containers"
  homepage "https://fenhao.app/"

  livecheck do
    url "https://fenhao.app/release.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "分号.app"

  # 仅清理管理器自身偏好、缓存与排序/快捷键配置；
  # 刻意保留分身应用、聊天记录容器及 Application Support 中的外接盘挂载记录（Storage.json 等）。
  zap trash: [
    "~/Library/Application Support/app.fenhao/Accounts.json",
    "~/Library/Caches/app.fenhao",
    "~/Library/Preferences/app.fenhao.plist",
    "~/Library/Saved Application State/app.fenhao.savedState",
  ]
end
