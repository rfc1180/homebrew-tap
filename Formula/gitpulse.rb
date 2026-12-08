class Gitpulse < Formula
  desc "Zero-dependency Go CLI for instant local git repository analytics, churn hotspots, and bus factor"
  homepage "https://github.com/rfc1180/gitpulse"
  url "https://github.com/rfc1180/gitpulse/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "cb8db565bb6ef21e5c087933a80426220c4ccfd33600f9506ccc52c6afaac931"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "gitpulse", shell_output("#{bin}/gitpulse --help 2>&1")
  end
end
