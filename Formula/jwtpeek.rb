class Jwtpeek < Formula
  desc "Zero-dependency Go CLI to decode, inspect expiry, and verify JWT signatures offline"
  homepage "https://github.com/rfc1180/jwtpeek"
  url "https://github.com/rfc1180/jwtpeek/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "7ce2318139a7ac4d407214c4eaa27d04372b3299536eb28838f1b518efc1124d"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "jwtpeek", shell_output("#{bin}/jwtpeek --help 2>&1")
  end
end
