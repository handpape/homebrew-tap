# handpape/homebrew-tap 의 Formula/gitglance.rb 원본 (템플릿).
# 0.2.1 / 78c4b4c05f546c4487786279402a92a46eaffd3514239108675194c01a1d885d / a076da64dfb626e08a963f412970103b4e145c7b4bd31580d7c9fd4d03a012ba 은 packaging/release.sh 가 채운다.
# 미리 빌드한 실행 파일(GitHub 릴리스, .github/workflows/release.yml)을 받으므로 Rust 빌드가 없다.
class Gitglance < Formula
  desc "Terminal dashboard for uncommitted and unpushed work across many git repos"
  homepage "https://github.com/handpape/gitglance"
  version "0.2.1"
  license "MIT"

  on_arm do
    url "https://github.com/handpape/gitglance/releases/download/v0.2.1/gitglance-v0.2.1-aarch64-apple-darwin.tar.gz"
    sha256 "78c4b4c05f546c4487786279402a92a46eaffd3514239108675194c01a1d885d"
  end
  on_intel do
    url "https://github.com/handpape/gitglance/releases/download/v0.2.1/gitglance-v0.2.1-x86_64-apple-darwin.tar.gz"
    sha256 "a076da64dfb626e08a963f412970103b4e145c7b4bd31580d7c9fd4d03a012ba"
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
