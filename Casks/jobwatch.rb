cask "jobwatch" do
  version "0.1.3"
  sha256 "9b59cd419b7b9d2e2351a5e0c59a4a3ec49f4dd7796f2c4f5d2cc066d180cb59"

  url "https://github.com/kzhxxn/JobWatch/releases/download/v#{version}/JobWatch-v#{version}.dmg"
  name "JobWatch"
  desc "Local-first launchd job observability menu bar app"
  homepage "https://github.com/kzhxxn/JobWatch"

  # ad-hoc 서명(미공증): 기본 설치는 격리 유지(Gatekeeper 적용) → 첫 실행 우클릭→열기,
  # 또는 `--no-quarantine` 옵션. 공증하면 이 단계 불필요.
  auto_updates false
  depends_on macos: :sonoma   # sonoma(14) 이상

  app "JobWatch.app"

  zap trash: [
    "~/Library/Application Support/JobWatch",
    "~/Library/LaunchAgents/com.jobwatch.user.*.plist",
  ]
end
