class Meter < Formula
  desc "Meter cloud and local AI inference into a signed, per-machine cost ledger"
  homepage "https://authensor.com"
  url "https://registry.npmjs.org/@authensor/meter/-/meter-0.4.0.tgz"
  sha256 "0337da19daafe9a21d56be707ae6efb01cf08d2806436bdde98e6521aeea8826"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir[libexec/"bin/*"]
  end

  test do
    assert_match "pricing catalog", shell_output("#{bin}/authensor-meter catalog")
  end
end
