class Hookbox < Formula
  desc "Zero-dependency Go CLI to catch, inspect, store, and replay webhooks locally"
  homepage "https://github.com/rfc1180/hookbox"
  url "https://github.com/rfc1180/hookbox/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1eb46c80722f65687afbf3da50a6b2d7d2da66fb1e07ff2de7be6ce6c1a220b4"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "hookbox", shell_output("#{bin}/hookbox --help 2>&1")
  end
end
