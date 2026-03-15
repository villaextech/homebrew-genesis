class Genesisai < Formula
  desc "Genesis AI — Install AI skills into your projects from the CLI"
  homepage "https://skills.villaextechnologies.com"
  url "https://github.com/villaextech/homebrew-genesis/releases/download/v1.0.0/genesisai-1.0.0.tar.gz"
  sha256 "a0030cc25228ebe300f292409422aac168f9fc093d4915b4892c8461dcd9a3c0"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "src", "package.json"
    bin.install_symlink libexec/"bin/genesisai.js" => "genesisai"
  end

  test do
    assert_match "genesisai", shell_output("#{bin}/genesisai --version")
  end
end
