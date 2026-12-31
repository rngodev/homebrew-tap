class Cli < Formula
  desc 'The CLI for the rngo data simulation API'
  homepage 'https://rngo.dev/docs/cli'
  version '0.46.0'

  if OS.mac? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.46.0/rngo-0.46.0-x86_64-apple-darwin.zip'
    sha256 '753675fd62d76871b3953930fb18fccd30d6369c5392818c3c987c164fc98352'
  end

  if OS.mac? && Hardware::CPU.arm?
    url 'https://github.com/rngodev/rngo/releases/download/0.46.0/rngo-0.46.0-aarch64-apple-darwin.zip'
    sha256 '969f9e307b786897d3cf5f83b26bdc2bd7b593c41e08561d5f7f4d7b9ca498e5'
  end

  if OS.linux? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.46.0/rngo-0.46.0-x86_64-unknown-linux-musl.zip'
    sha256 '9c42eb2093b7a024a2669d503f0da0ab5098efea6a8262ba99bbe87dcd4fceb1'
  end

  def install
    bin.install 'rngo'
  end

  test do
    system "#{bin}/rngo"
  end
end
