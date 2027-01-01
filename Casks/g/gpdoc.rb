cask "gpdoc" do
  arch arm: "node", intel: "repetere/tap/gpdoc-node"

  version "1.40.0"
  sha256 "cc093b72bec721f9c1b2aa9121401b4dfb05a8900cf15ee616503f870f840caa"

  url "https://github.com/repetere/homebrew-tap/releases/download/gpdoc-cli-v#{version}/gpdoc-cli-#{version}-runtime.tar.gz"
  name "GPDoc CLI"
  desc "Document tools and terminal editor"
  homepage "https://gpdoc.io/cli"

  livecheck do
    url "https://github.com/repetere/homebrew-tap/releases"
    regex(/^gpdoc-cli-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on formula: arch

  command_wrapper "gpdoc",
                  executable: "#{HOMEBREW_PREFIX}/opt/#{File.basename(arch)}/bin/node",
                  args:       ["#{staged_path}/gpdoc-runtime/node_modules/@gpdoc/cli/bin/gpdoc.js"]
end
