class AuthensorShield < Formula
  desc "VPN for AI apps - local proxy with safety scanning"
  homepage "https://authensor.com"
  url "https://registry.npmjs.org/@authensor/shield/-/shield-0.1.0.tgz"
  sha256 "placeholder_sha256"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", "--prefix", libexec, *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "authensor-shield", shell_output("#{bin}/authensor-shield --version")
  end
end
