# handpape/homebrew-tap 의 Formula/claudemgr.rb 원본 (템플릿).
# 0.1.0 / 94ec62c90b103520eb50004374f370cd511c397cb847db647ecd45b5faefd147 / f832121dbca8f00c78a5ba1a606ce285f8f665592f6ee95c4ad923fca266d80b 은 packaging/release.sh 가 채운다.
# 미리 빌드한 실행 파일(GitHub 릴리스, .github/workflows/release.yml)을 받으므로 Rust 빌드가 없다.
class Claudemgr < Formula
  desc "Terminal app to view and manage Claude Code settings, plugins, skills and MCP"
  homepage "https://github.com/handpape/claudemgr"
  license "MIT"

  depends_on :macos

  # on_arm/on_intel 안에 url 을 두면 brew audit 가 막는다 → if 로 나눈다
  if Hardware::CPU.arm?
    url "https://github.com/handpape/claudemgr/releases/download/v0.1.0/claudemgr-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "94ec62c90b103520eb50004374f370cd511c397cb847db647ecd45b5faefd147"
  else
    url "https://github.com/handpape/claudemgr/releases/download/v0.1.0/claudemgr-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "f832121dbca8f00c78a5ba1a606ce285f8f665592f6ee95c4ad923fca266d80b"
  end

  def install
    bin.install "claudemgr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claudemgr --version")
    assert_match "claudemgr", shell_output("#{bin}/claudemgr --help")
  end
end
