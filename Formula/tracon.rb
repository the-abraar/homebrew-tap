class Tracon < Formula
  desc "Air-traffic-control radar for your local AI coding agent sessions"
  homepage "https://github.com/the-abraar/TRACON"
  version "beta_0.2"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/the-abraar/TRACON/releases/download/beta_0.2/tracon-macos-arm64.zip"
    sha256 "129fe6b7f2c1a1eba5bf220b0def996c178ce40ba3d290d454b556898af41696"
  end
  on_intel do
    url "https://github.com/the-abraar/TRACON/releases/download/beta_0.2/tracon-macos-x64.zip"
    sha256 "5c5045ae6332f21ede1631b294b94006a49b49b85212d8d9823b26ee1e4d2485"
  end

  def install
    bin.install "tracon"
  end

  test do
    assert_match "usage: tracon", shell_output("#{bin}/tracon nope 2>&1", 2)
  end
end
