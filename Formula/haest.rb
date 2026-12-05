# frozen_string_literal: true

class Haest < Formula
  desc "haest, the command line agent"
  homepage "https://github.com/haest-werk/haest#readme"
  version "0.11.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/haest-werk/haest/releases/download/v0.11.0/haest-cli-aarch64-apple-darwin.tar.xz"
      sha256 "7d5f4d803c78c88ffb7db3e2cd1040f372e7c15d2deb23923171112783aae2d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/haest-werk/haest/releases/download/v0.11.0/haest-cli-x86_64-apple-darwin.tar.xz"
      sha256 "491ab9e4b3d8ce99a9465be58883c536fc0ea8744293aee7f9a77350f7c34b61"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/haest-werk/haest/releases/download/v0.11.0/haest-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "50da4cc0bd7f4ab24b3ca7d9b20fdfb55da0c6fab12658d1213ea7a48ff3b79d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/haest-werk/haest/releases/download/v0.11.0/haest-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b7904a6cb42716213b662b5b4c422ee28239211ba7c3cd96beb0d77cd1915a07"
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
