class Hisar < Formula
  desc "End-to-end encrypted password, SSH-key and secrets manager for developers."
  homepage "https://tryhisar.com"
  url "https://github.com/tosunlab/hisar/releases/download/cli-0.1.1/hisar-0.1.1-linux-arm64.tar.gz"
  sha256 "e2db85cc26a358f1fbf84917301390b9cbcf6d54b163af9018941d68d81c0212"
  license "GPL-3.0"

  deny_network_access!

  def install
    system "./configure", "--disable-silent-rules", *std_configure_args
    # system "cmake", "-S", ".", "-B", "build", *std_cmake_args
  end

  test do
    system "false"
  end
end
