class Hookbox < Formula
  desc "Zero-dependency Go CLI to catch, inspect, store, and replay webhooks locally"
  homepage "https://github.com/rfc1180/hookbox"
  url "https://github.com/rfc1180/hookbox/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "d23ee129f81adff677e539bfba0f0581dea12421f7ca8a279f867b594006a826"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "hookbox", shell_output("#{bin}/hookbox --help 2>&1")
  end
end
