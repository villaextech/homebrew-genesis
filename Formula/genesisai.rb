class Genesisai < Formula
  desc "Genesis AI — Install AI skills into your projects from the CLI"
  homepage "https://skills.villaextechnologies.com"
  url "https://github.com/villaextech/homebrew-genesis/releases/download/v1.0.0/genesisai-1.0.0.tar.gz"
  sha256 "12a4e93afddc40a59db4b6857577db891e3d7b20dd5d4ca8a105bcca8e8d10cd"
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
