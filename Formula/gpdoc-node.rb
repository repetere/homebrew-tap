class GpdocNode < Formula
  desc "Node.js runtime for GPDoc on Intel Macs"
  homepage "https://nodejs.org/"
  url "https://nodejs.org/dist/v26.15.1/node-v26.15.1-darwin-x64.tar.gz"
  version "26.15.1"
  sha256 "e03baed9ebdf74d98987bff133984d3546458ace517fe6669c6e995ff0c61a32"
  license "MIT"

  keg_only "GPDoc uses this runtime directly without replacing the system Node.js"

  depends_on arch: :x86_64
  depends_on :macos

  def install
    bin.install "bin/node"
    prefix.install "LICENSE"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/node --version").strip
  end
end
