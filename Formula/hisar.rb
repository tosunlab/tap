class Hisar < Formula
  desc "End-to-end encrypted password, SSH-key and secrets manager for developers"
  homepage "https://tryhisar.com"
  version "0.1.1"
  license "GPL-3.0-only"
  version_scheme 1

  livecheck do
    url :stable
    regex(/^cli[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/tosunlab/hisar/releases/download/cli-#{version}/hisar-#{version}-darwin-arm64.tar.gz"
      sha256 "cdc3861c0a45091224639b88aab29904af428342756a117671c93d6774533782"
    end
    on_intel do
      url "https://github.com/tosunlab/hisar/releases/download/cli-#{version}/hisar-#{version}-darwin-amd64.tar.gz"
      sha256 "1446b2742d2a87b05dfce656eaf962c5502628a656c9a2aef0c355ca13184773"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tosunlab/hisar/releases/download/cli-#{version}/hisar-#{version}-linux-arm64.tar.gz"
      sha256 "e2db85cc26a358f1fbf84917301390b9cbcf6d54b163af9018941d68d81c0212"
    end
    on_intel do
      url "https://github.com/tosunlab/hisar/releases/download/cli-#{version}/hisar-#{version}-linux-amd64.tar.gz"
      sha256 "7aaaf74cda248304f07a96139b704e1d7a12cd7e78b217f350f26005c55ae205"
    end
  end

  def install
    bin.install "hisar", "hisar-ssh-sign"
  end

  def caveats
    <<~EOS
      This is the standalone hisar: sign in with `hisar login`.
      With the Hisar app on a Mac, hisar works through the app instead:
      Settings → Developer tools → Install command-line tool.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hisar --version")
  end
end
