class Jwtpeek < Formula
  desc "Zero-dependency Go CLI to decode, inspect expiry, and verify JWT signatures offline"
  homepage "https://github.com/rfc1180/jwtpeek"
  url "https://github.com/rfc1180/jwtpeek/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c8b29cdce300b9392455b6a35dcca65616a364fdd3c7817b89def022470bb386"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "jwtpeek", shell_output("#{bin}/jwtpeek --help 2>&1")
  end
end
