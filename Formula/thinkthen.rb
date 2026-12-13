class Thinkthen < Formula
  desc "Typed questions about records"
  homepage "https://github.com/botassembly/thinkthen"
  version "0.3.0"
  license "MIT"
  if OS.mac?
    depends_on arch: :arm64
    depends_on macos: :sequoia
    url "https://github.com/botassembly/thinkthen/releases/download/v0.3.0/thinkthen-0.3.0-macos-arm64.tar.gz"
    sha256 "9f567468583172cf327ddfb035023e429e8275691851853c105f0325a7105f44"
  elsif Hardware::CPU.arm?
    url "https://github.com/botassembly/thinkthen/releases/download/v0.3.0/thinkthen-0.3.0-linux-arm64.tar.gz"
    sha256 "ab7b202255f98e875709ff5198b8efc5b6fd11ef58f0dbcd520db083d028444b"
  else
    url "https://github.com/botassembly/thinkthen/releases/download/v0.3.0/thinkthen-0.3.0-linux-x86_64.tar.gz"
    sha256 "3ffc02a05d17c366c39b036517096a59063fe15bba6718a79440b2daa163f5d5"
  end
  def install
    bin.install "thinkthen"
    man1.install "thinkthen.1"
    pkgshare.install "THIRD-PARTY-NOTICES"
  end
  test do
    assert_match "thinkthen 0.3.0", shell_output("#{bin}/thinkthen --version")
  end
end
