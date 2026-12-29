class Cli < Formula
  desc 'The CLI for the rngo data simulation API'
  homepage 'https://rngo.dev/docs/cli'
  version '0.44.0'

  if OS.mac? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.44.0/rngo-0.44.0-x86_64-apple-darwin.zip'
    sha256 'e1ac95810b963fe2dbe52a2127256f338eb579a8f5655477c1873823f5f46a3d'
  end

  if OS.mac? && Hardware::CPU.arm?
    url 'https://github.com/rngodev/rngo/releases/download/0.44.0/rngo-0.44.0-aarch64-apple-darwin.zip'
    sha256 'e03174e6fec7e2cf221da1bf9ca4c9d63f04a6aa542404bb26334e8322853c7c'
  end

  if OS.linux? && Hardware::CPU.intel?
    url 'https://github.com/rngodev/rngo/releases/download/0.44.0/rngo-0.44.0-x86_64-unknown-linux-musl.zip'
    sha256 '4d1b591cc578226cb151dc83ff105231d6b5883d1837c316f8059d0a4f1aad56'
  end

  def install
    bin.install 'rngo'
  end

  test do
    system "#{bin}/rngo"
  end
end
