class Cli < Formula
  desc 'The CLI for the rngo data simulation API'
  homepage 'https://rngo.dev/docs/cli'
  version '0.42.0'

  if OS.mac? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.42.0/rngo-0.42.0-x86_64-apple-darwin.zip'
    sha256 '0391c9f52aa8c6bb509e93ea33339d00e8c8c85ed954eb0ded6938c588e436c6'
  end

  if OS.mac? && Hardware::CPU.arm?
    url 'https://github.com/rngodev/rngo/releases/download/0.42.0/rngo-0.42.0-aarch64-apple-darwin.zip'
    sha256 '0c57d816d118414c1fbd12f2a795d07446d3c77a839fde31eee2ce12bf8bcb52'
  end

  if OS.linux? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.42.0/rngo-0.42.0-x86_64-unknown-linux-musl.zip'
    sha256 '400281b21be10807fae64b0789344f19c8562f9c6095e6c7a0598ee163918045'
  end

  def install
    bin.install 'rngo'
  end

  test do
    system "#{bin}/rngo"
  end
end
