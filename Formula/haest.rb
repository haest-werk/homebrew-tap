# frozen_string_literal: true

class Haest < Formula
  desc "haest, the command line agent"
  homepage "https://github.com/haest-werk/haest#readme"
  version "0.11.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/haest-werk/haest/releases/download/v0.11.1/haest-cli-aarch64-apple-darwin.tar.xz"
      sha256 "f25cfc3b31c21d74264dbf52b22ebc0fec7b50089147882c74890fe558751437"
    end
    if Hardware::CPU.intel?
      url "https://github.com/haest-werk/haest/releases/download/v0.11.1/haest-cli-x86_64-apple-darwin.tar.xz"
      sha256 "97798c2c49a4d22511a795207152f50b0a4fa7b86a19037abc56e9d8a66d17cb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/haest-werk/haest/releases/download/v0.11.1/haest-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3560c1102ffc52dd968a14f94d68def4e37cb1903e44a025da940758635674df"
    end
    if Hardware::CPU.intel?
      url "https://github.com/haest-werk/haest/releases/download/v0.11.1/haest-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "837e9e5c70453c3ac986d70ecc4f70a1c3a66f27341c87302b3a5aaa75b494a0"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "haest"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "haest"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "haest"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "haest"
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
