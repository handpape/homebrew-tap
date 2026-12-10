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
    url "https://github.com/handpape/gitglance/releases/download/v0.4.0/gitglance-v0.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "a934e0191d48ce625dd4bc258b44d78d264fafcfd1f71efe6a3fbe202e5f9a89"
  else
    url "https://github.com/handpape/gitglance/releases/download/v0.4.0/gitglance-v0.4.0-x86_64-apple-darwin.tar.gz"
    sha256 "2684ec669353957a4b88cbef42982bd24b1dddad770d3107d80a855c93284f99"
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
