class Diskhog < Formula
  desc "Zero-dependency Go CLI to analyze disk usage and find reclaimable dev bloat (node_modules, target, .venv)"
  homepage "https://github.com/rfc1180/diskhog"
  url "https://github.com/rfc1180/diskhog/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d2975f5f6d0b7e86c606b9b15a87608a911f195186158c133e0be22dce9ee733"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "diskhog", shell_output("#{bin}/diskhog --help 2>&1")
  end
end
