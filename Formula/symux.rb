# The symux command, built; its code is not published. Written by symux's scripts/release.sh from its template, for
# the tap omar-karray/homebrew-symux (Formula/symux.rb).
class Symux < Formula
  desc "See and drive every Claude session, project, stack and server on your machines"
  homepage "https://github.com/omar-karray/homebrew-symux"
  url "https://github.com/omar-karray/homebrew-symux/releases/download/v0.2.0/symux-0.2.0-macos-arm64.tar.gz"
  sha256 "9296bcbd0a2bfcffa69c112d1da773450b52f54bdb60b108cf2c9409531e97db"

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
