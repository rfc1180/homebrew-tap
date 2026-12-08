class Hashdir < Formula
  desc "Zero-dependency Go CLI for deterministic directory hashing, manifest sealing, and integrity checks"
  homepage "https://github.com/rfc1180/hashdir"
  url "https://github.com/rfc1180/hashdir/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "dc3a1de4c350e055d9da877d4c5720f1596d8c81ac9d2f1f295b9634af89f82d"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "hashdir", shell_output("#{bin}/hashdir --help 2>&1")
  end
end
