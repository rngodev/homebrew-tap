class Cli < Formula
  desc 'The CLI for the rngo data simulation API'
  homepage 'https://rngo.dev/docs/cli'
  version '0.45.0'

  if OS.mac? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.45.0/rngo-0.45.0-x86_64-apple-darwin.zip'
    sha256 'e578c6fb94a227a343edc23bd2c8c018c06425cf4d4409d0c5903e6c20e69aa5'
  end

  if OS.mac? && Hardware::CPU.arm?
    url 'https://github.com/rngodev/rngo/releases/download/0.45.0/rngo-0.45.0-aarch64-apple-darwin.zip'
    sha256 '7b9a167d443062811849a82094cb1bf86b58ccf8ddade467c334d060d20a42f5'
  end

  if OS.linux? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.45.0/rngo-0.45.0-x86_64-unknown-linux-musl.zip'
    sha256 'b2b4fc5555904cbb5e12ad95875fe8858b225afcde68e4a082ad96145332127d'
  end

  def install
    bin.install 'rngo'
  end

  test do
    system "#{bin}/rngo"
  end
end
