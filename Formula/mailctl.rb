class Mailctl < Formula
  desc "Declarative email configuration for custom domains"
  homepage "https://github.com/zoolcoder/mailctl"
  license "Apache-2.0"

  # The version is parsed from the archive name, so it is not restated here.
  # livecheck gives the scheduled bump workflow something to compare against.
  livecheck do
    url :stable
    strategy :github_latest
  end

  # Installs the release binary rather than building from source: mailctl is a
  # single static binary with one non-stdlib dependency, so a source build would
  # pull in the whole Go toolchain to produce the same bytes.
  on_macos do
    on_arm do
      url "https://github.com/zoolcoder/mailctl/releases/download/v0.1.0/mailctl_v0.1.0_darwin_arm64.tar.gz"
      sha256 "e46d4770e6b0cbb2aa649bcd188f7b2bfbe7d5f2318809edf170a9777ba915b6"
    end

    on_intel do
      url "https://github.com/zoolcoder/mailctl/releases/download/v0.1.0/mailctl_v0.1.0_darwin_amd64.tar.gz"
      sha256 "70c506e61dee00f4e91e9ef920f6b3166ce431d692e101527b857eb00fa9017c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zoolcoder/mailctl/releases/download/v0.1.0/mailctl_v0.1.0_linux_arm64.tar.gz"
      sha256 "ca3abfb37ae2e41b4f8264afb495036842bec0bd006aaf7550c754101e2656b1"
    end

    on_intel do
      url "https://github.com/zoolcoder/mailctl/releases/download/v0.1.0/mailctl_v0.1.0_linux_amd64.tar.gz"
      sha256 "55944d2a38b8e243db92c7dab63fbccf266153fadcfa89160f859f1e16674252"
    end
  end

  def install
    bin.install "mailctl"
    doc.install "README.md"
    # Apache-2.0 section 4 requires both to travel with a distribution, and the
    # release archives carry them for exactly that reason.
    pkgshare.install "LICENSE", "NOTICE"
  end

  test do
    assert_match "mailctl v#{version}", shell_output("#{bin}/mailctl version")

    # Planning reads live provider state, so the only offline assertion worth
    # making is that the binary rejects a config it cannot parse instead of
    # exiting zero.
    (testpath/"mailctl.yaml").write("version: 99\n")
    output = shell_output("#{bin}/mailctl plan -config #{testpath}/mailctl.yaml 2>&1", 1)
    assert_match "version", output
  end
end
