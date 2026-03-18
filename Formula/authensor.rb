class Authensor < Formula
  desc "Open-source safety stack for AI agents"
  homepage "https://authensor.com"
  url "https://registry.npmjs.org/@authensor/cli/-/cli-0.1.0.tgz"
  sha256 "placeholder_sha256"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", "--prefix", libexec, *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "authensor", shell_output("#{bin}/authensor --version")
  end
end
