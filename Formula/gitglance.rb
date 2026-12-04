# handpape/homebrew-tap 의 Formula/gitglance.rb 원본 (템플릿).
# 0.2.0 / 40a2591a85570bfa146e2c26f92750f6bc9efbf0323cee91c73f607069f5ea46 / 5385e0a7b20a76b3f2e804f75bdf9dfddfd4e0b5267489909f4c90508570e2b3 은 packaging/release.sh 가 채운다.
# 미리 빌드한 실행 파일(GitHub 릴리스, .github/workflows/release.yml)을 받으므로 Rust 빌드가 없다.
class Gitglance < Formula
  desc "Terminal dashboard for uncommitted and unpushed work across many git repos"
  homepage "https://github.com/handpape/gitglance"
  version "0.2.0"
  license "MIT"

  on_arm do
    url "https://github.com/handpape/gitglance/releases/download/v0.2.0/gitglance-v0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "40a2591a85570bfa146e2c26f92750f6bc9efbf0323cee91c73f607069f5ea46"
  end
  on_intel do
    url "https://github.com/handpape/gitglance/releases/download/v0.2.0/gitglance-v0.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "5385e0a7b20a76b3f2e804f75bdf9dfddfd4e0b5267489909f4c90508570e2b3"
  end

  depends_on :macos

  def install
    bin.install "gitglance"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitglance --version")
    # 저장소가 없는 폴더는 빈 JSON 배열
    assert_equal "[]", shell_output("#{bin}/gitglance --json #{testpath}").strip
  end
end
