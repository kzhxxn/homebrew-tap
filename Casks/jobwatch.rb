cask "jobwatch" do
  version "0.1.5"
  sha256 "59baeb62b4c6e48e4d76a201cbe06e7c1fd9047208c5fc7d5fb03051a09ab5c9"

  url "https://github.com/kzhxxn/JobWatch/releases/download/v#{version}/JobWatch-v#{version}.dmg"
  name "JobWatch"
  desc "Local-first launchd job observability menu bar app"
  homepage "https://github.com/kzhxxn/JobWatch"

  # ad-hoc 서명(미공증): Gatekeeper가 첫 실행 차단("개발자 확인 불가", 손상 아님).
  # 허용: 시스템 설정 → 개인정보 보호 및 보안 → "확인 없이 열기".
  # (macOS 15+에선 우클릭→열기·/Applications xattr 모두 막힘 → 위 GUI 경로 사용)
  # 공증하면 이 단계 불필요.
  auto_updates false
  depends_on macos: :sonoma   # sonoma(14) 이상

  app "JobWatch.app"

  zap trash: [
    "~/Library/Application Support/JobWatch",
    "~/Library/LaunchAgents/com.jobwatch.user.*.plist",
  ]
end
