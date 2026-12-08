class Httpprobe < Formula
  desc "Zero-dependency Go CLI for concurrent HTTP/API latency profiling and CI SLA gates"
  homepage "https://github.com/rfc1180/httpprobe"
  url "https://github.com/rfc1180/httpprobe/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "977f45fac273789e3929ce7b5b50cfa5a0f847084ed46748032839e06316abe3"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "httpprobe", shell_output("#{bin}/httpprobe --help 2>&1")
  end
end
