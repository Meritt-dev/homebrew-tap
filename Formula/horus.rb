class Horus < Formula
  desc "Local-first, source-aware production-incident investigation engine"
  homepage "https://horus.sh"
  version "0.24.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Meritt-dev/horus/releases/download/v0.24.8/horus-cli-aarch64-apple-darwin.tar.gz"
      sha256 "341efe9cb389adb0b69c2d16c521969d5d5fdb84052877f4f1b68c2df7a2715c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Meritt-dev/horus/releases/download/v0.24.8/horus-cli-x86_64-apple-darwin.tar.gz"
      sha256 "43edaad8f945c31cad1aa6a8cb880fcdbe09641afb9904f281c3684c2b5406dd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Meritt-dev/horus/releases/download/v0.24.8/horus-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f71845b580a21ae7606b46bec4ae540ef7c3eafc5deeafa176d8cb7822e525b8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Meritt-dev/horus/releases/download/v0.24.8/horus-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25f3f435c2ac48fc464dffb2e94682651317cefa12adc86bdc3fead15117d5f0"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "horus"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "horus"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "horus"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "horus"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
