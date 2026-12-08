class Urlkit < Formula
  desc "Zero-dependency Go CLI to parse, edit, clean tracking params, and encode/decode URLs"
  homepage "https://github.com/rfc1180/urlkit"
  url "https://github.com/rfc1180/urlkit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "68a8a64c8f582621aa1fa6275356076e1fbadbaff9d4e6b88a704afcc8ceb6ef"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "urlkit", shell_output("#{bin}/urlkit --help 2>&1")
  end
end
