class Didwhat < Formula
  desc "What did I do? Your commits across every git repo under a folder, grouped by day."
  homepage "https://github.com/neosergio/didwhat"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/neosergio/didwhat/releases/download/v0.4.0/didwhat-aarch64-apple-darwin.tar.xz"
      sha256 "9a0170073ed27460544794a9f0be778fb63c2ee8a4b46d383228c3098c4e920b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/neosergio/didwhat/releases/download/v0.4.0/didwhat-x86_64-apple-darwin.tar.xz"
      sha256 "d855536d53057d84e492876bb5e35459327b8c87c5326a4de9ff5c6bb4437cd5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/neosergio/didwhat/releases/download/v0.4.0/didwhat-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "68fab9ddbde785afde2f8c1b243ea3f3fd70e0d332875934e5d25c840e32a8b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/neosergio/didwhat/releases/download/v0.4.0/didwhat-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bd352ddda3cfaed0cbe17fb8de194a96bccf289c6602e62c16be1b4da11cb5a5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "didwhat"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "didwhat"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "didwhat"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "didwhat"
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
