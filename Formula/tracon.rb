class Tracon < Formula
  desc "Air-traffic-control radar for your local AI coding agent sessions"
  homepage "https://github.com/the-abraar/TRACON"
  version "beta_0.3"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/the-abraar/TRACON/releases/download/beta_0.3/tracon-macos-arm64.zip"
    sha256 "3bcfcbe75d4b749a935fd5cfcce32c598ccb443f353512c547fa7ee65d3bf50f"
  end
  on_intel do
    url "https://github.com/the-abraar/TRACON/releases/download/beta_0.3/tracon-macos-x64.zip"
    sha256 "f26dd79eea28ff35fe3c1f5033896934fcda275979d3cb60bf757b88375025c5"
  end

  def install
    bin.install "tracon"
  end

  test do
    assert_match "usage: tracon", shell_output("#{bin}/tracon nope 2>&1", 2)
  end
end
