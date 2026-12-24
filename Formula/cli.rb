class Cli < Formula
  desc 'The CLI for the rngo data simulation API'
  homepage 'https://rngo.dev/docs/cli'
  version '0.43.0'

  if OS.mac? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.43.0/rngo-0.43.0-x86_64-apple-darwin.zip'
    sha256 '9702ebaa563c966f6cadcc969f3663ca2ccb360ac740a5c395db4be63616a24a'
  end

  if OS.mac? && Hardware::CPU.arm?
    url 'https://github.com/rngodev/rngo/releases/download/0.43.0/rngo-0.43.0-aarch64-apple-darwin.zip'
    sha256 '3b4bdd6505e0a51d8af247a5709b78824d14699eda2a87996f6d11591a4884c8'
  end

  if OS.linux? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.43.0/rngo-0.43.0-x86_64-unknown-linux-musl.zip'
    sha256 'fe3c1942133bf45b2eb3423b30f6c395f634e23f8ddce825df1de0a4700beee0'
  end

  def install
    bin.install 'rngo'
  end

  test do
    system "#{bin}/rngo"
  end
end
