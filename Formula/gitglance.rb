# handpape/homebrew-tap 의 Formula/gitglance.rb 원본 (템플릿).
# 버전 · sha256 자리표시(밑줄 둘로 감싼 이름)는 packaging/release.sh 가 릴리스 때 채운다.
# 미리 빌드한 실행 파일(GitHub 릴리스, .github/workflows/release.yml)을 받으므로 Rust 빌드가 없다.
class Gitglance < Formula
  desc "Terminal dashboard for uncommitted and unpushed work across many git repos"
  homepage "https://github.com/handpape/gitglance"
  license "MIT"

  depends_on :macos

  # on_arm/on_intel 안에 url 을 두면 brew audit 가 막는다 → if 로 나눈다
  if Hardware::CPU.arm?
    url "https://github.com/handpape/gitglance/releases/download/v0.3.0/gitglance-v0.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "949c86d056a0285146f8f60b247873d6bf1232f275c738b166eed2e8eb373962"
  else
    url "https://github.com/handpape/gitglance/releases/download/v0.3.0/gitglance-v0.3.0-x86_64-apple-darwin.tar.gz"
    sha256 "c51bdf2d6ecd8a0305a1e3d20e1fcc67c2a8dcf0442dde9529fed7d7c0e925fc"
  end

  def install
    bin.install "gitglance"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitglance --version")
    # 저장소가 없는 폴더는 빈 JSON 배열
    assert_equal "[]", shell_output("#{bin}/gitglance --json #{testpath}").strip
  end
end
