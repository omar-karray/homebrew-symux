# The symux command, built; its code is not published. Written by symux's scripts/release.sh from its template, for
# the tap omar-karray/homebrew-symux (Formula/symux.rb).
class Symux < Formula
  desc "See and drive every Claude session, project, stack and server on your machines"
  homepage "https://github.com/omar-karray/homebrew-symux"
  url "https://github.com/omar-karray/homebrew-symux/releases/download/v0.3.0/symux-0.3.0-macos-arm64.tar.gz"
  sha256 "12662887ed0129c8bd2cecf8b47eeee79d5b27c11181914d952f3db2729b2cc4"

  # poured as it is, without the build checks (current Command Line Tools) that installing from `url` asks for
  bottle do
    root_url "https://github.com/omar-karray/homebrew-symux/releases/download/v0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "73fb9236c46264c73cf5da131921358d596f08c3f66d6d9a12c18ad82e88eaff"
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    # the executable finds its resource bundles beside itself: they go together, the script runs it from there
    libexec.install "libexec/symux", *Dir["libexec/*.bundle"]
    bin.install "bin/symux"
    doc.install "CHANGELOG.md"
  end

  # the version Homebrew reads from the URL's release tag (v<version>) is the one the command says
  test do
    assert_equal version.to_s, shell_output("#{bin}/symux --version").strip
  end
end
