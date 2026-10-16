class Tracon < Formula
  desc "Air-traffic-control radar for your local AI coding agent sessions"
  homepage "https://github.com/the-abraar/TRACON"
  version "beta_0.1"
  license "MIT"

  on_arm do
    url "https://github.com/the-abraar/TRACON/releases/download/beta_0.1/tracon-macos-arm64.zip"
    sha256 "c09dfe3e61916e1d627947c60bce8f01326e45da0b15b3253016a6a37d6b38bb"
  end
  on_intel do
    url "https://github.com/the-abraar/TRACON/releases/download/beta_0.1/tracon-macos-x64.zip"
    sha256 "9ae1cd392a3d1bf5c850840a374f7967c07ddc93a3417a886d36b5073d931eee"
  end

  def install
    bin.install "tracon"
  end

  test do
    assert_match "usage: tracon", shell_output("#{bin}/tracon nope 2>&1", 2)
  end
end
