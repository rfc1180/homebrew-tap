class Timekit < Formula
  desc "Zero-dependency Go CLI for Unix/ISO-8601 timestamp conversion, multi-timezone clocks, and duration math"
  homepage "https://github.com/rfc1180/timekit"
  url "https://github.com/rfc1180/timekit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a0df87f9635d089ab27d230fb37288912e8ae378360e052bc1ec913a49860dbb"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "timekit", shell_output("#{bin}/timekit --help 2>&1")
  end
end
