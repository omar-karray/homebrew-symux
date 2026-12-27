# The symux command, built; its code is not published. Written by symux's scripts/release.sh from its template, for
# the tap omar-karray/homebrew-symux (Formula/symux.rb).
class Symux < Formula
  desc "See and drive every Claude session, project, stack and server on your machines"
  homepage "https://github.com/omar-karray/homebrew-symux"
  url "https://github.com/omar-karray/homebrew-symux/releases/download/v0.2.1/symux-0.2.1-macos-arm64.tar.gz"
  sha256 "f1b9b600c7a6cb602ee4f298fa1d641461ce9583618aebbfe6ca318748cc9336"

  # poured as it is, without the build checks (current Command Line Tools) that installing from `url` asks for
  bottle do
    root_url "https://github.com/omar-karray/homebrew-symux/releases/download/v0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "e2348d4a5c07a0c3dd530023a863acad30301f5532d4ea7a783dbc75edd29b1e"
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
