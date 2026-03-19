class Genesisai < Formula
  desc "Genesis AI — Install AI skills into your projects from the CLI"
  homepage "https://genesisai.villaextechnologies.com"
  url "https://github.com/villaextech/homebrew-genesis/releases/download/v1.1.0/genesisai-1.1.0.tar.gz"
  sha256 "3ee69ad24f38c6daf0bbb035482aff22197df3315df3835b3893aa3a164f9a3a"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "src", "package.json"
    bin.install_symlink libexec/"bin/genesisai.js" => "genesisai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/genesisai --version")
  end
end
