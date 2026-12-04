# handpape/homebrew-tap 의 Formula/sweep.rb 원본 (템플릿).
# 버전 · sha256 자리표시(밑줄 둘로 감싼 이름)는 packaging/release.sh 가 릴리스 때 채운다.
# 미리 빌드한 실행 파일(GitHub 릴리스, .github/workflows/release.yml)을 받으므로 Rust 빌드가 없다.
class Sweep < Formula
  desc "Find and clean build folders: target, node_modules, .venv, DerivedData"
  homepage "https://github.com/handpape/sweep"
  license "MIT"

  depends_on :macos

  # on_arm/on_intel 안에 url 을 두면 brew audit 가 막는다 → if 로 나눈다
  if Hardware::CPU.arm?
    url "https://github.com/handpape/sweep/releases/download/v0.1.0/sweep-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "6c9d062f83951085ca679ae2a3faa4a618249365ee5d5a0ad64a2a51ba90cb24"
  else
    url "https://github.com/handpape/sweep/releases/download/v0.1.0/sweep-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "febc4f0bcfe1d73731549cdeb214d85203e45b9cd5cadefeb99700bd3d1411d1"
  end

  def install
    bin.install "sweep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sweep --version")
  end
end
