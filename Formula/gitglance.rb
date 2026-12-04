# handpape/homebrew-tap 의 Formula/gitglance.rb 원본 (템플릿).
# 0.1.1 / e65a42d3e1bb4e7cef9f63d51bf89fbdf705f0ad3be4b513f9e2e11d9b3931a3 / 98b2e02ff6d65dece61c1d24a36b2d1c0813ebe58c2da2b4d2ece0dab145085e 은 packaging/release.sh 가 채운다.
# 미리 빌드한 실행 파일(GitHub 릴리스, .github/workflows/release.yml)을 받으므로 Rust 빌드가 없다.
class Gitglance < Formula
  desc "Terminal dashboard for uncommitted and unpushed work across many git repos"
  homepage "https://github.com/handpape/gitglance"
  version "0.1.1"
  license "MIT"

  on_arm do
    url "https://github.com/handpape/gitglance/releases/download/v0.1.1/gitglance-v0.1.1-aarch64-apple-darwin.tar.gz"
    sha256 "e65a42d3e1bb4e7cef9f63d51bf89fbdf705f0ad3be4b513f9e2e11d9b3931a3"
  end
  on_intel do
    url "https://github.com/handpape/gitglance/releases/download/v0.1.1/gitglance-v0.1.1-x86_64-apple-darwin.tar.gz"
    sha256 "98b2e02ff6d65dece61c1d24a36b2d1c0813ebe58c2da2b4d2ece0dab145085e"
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
