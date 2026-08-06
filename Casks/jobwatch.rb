cask "jobwatch" do
  version "0.1.4"
  sha256 "7b1b4c38079c30a7888b26a9900cf293b60111ab32bf256b23fd87a378623a24"

  url "https://github.com/kzhxxn/JobWatch/releases/download/v#{version}/JobWatch-v#{version}.dmg"
  name "JobWatch"
  desc "Local-first launchd job observability menu bar app"
  homepage "https://github.com/kzhxxn/JobWatch"

  # ad-hoc 서명(미공증): Gatekeeper가 첫 실행 차단.
  # macOS 15+: 시스템 설정 → 개인정보 보호 및 보안 → "확인 없이 열기"
  #   (또는 터미널: xattr -dr com.apple.quarantine /Applications/JobWatch.app)
  # macOS 14: 우클릭 → 열기. 공증하면 불필요.
  auto_updates false
  depends_on macos: :sonoma   # sonoma(14) 이상

  app "JobWatch.app"

  zap trash: [
    "~/Library/Application Support/JobWatch",
    "~/Library/LaunchAgents/com.jobwatch.user.*.plist",
  ]
end
