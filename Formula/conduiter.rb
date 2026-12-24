class Conduiter < Formula
  desc "Send files straight from one computer to another"
  homepage "https://conduiter.com"
  version "0.1.6"
  license :cannot_represent # not open source

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://conduiter.com/download/cli/conduiter-#{version}-macos-arm64.tar.gz"
      sha256 "b3b5432c2131103780b5e80ab48d39ef78b75a49444844d1fe07e88f46503503"
    end
  end

  on_linux do
    on_intel do
      url "https://conduiter.com/download/cli/conduiter-#{version}-linux-x86_64.tar.gz"
      sha256 "d342ce6581f3099999727cd16ecd3bdc3eeb68990de7232135ffc32bf7214eb0"
    end
    on_arm do
      url "https://conduiter.com/download/cli/conduiter-#{version}-linux-arm64.tar.gz"
      sha256 "572d31790792c1977d57a977d5f8d1b045586d7c5d0d13777a5af834fa9643fa"
    end
  end

  def install
    # The agent sits beside the command line, which looks for it there.
    libexec.install "conduiter", "conduiterd"
    bin.install_symlink libexec/"conduiter"
  end

  def caveats
    <<~EOS
      Start and sign in:
        conduiter up            (on a server: conduiter up --server)
      Run it as a service of your user:
        conduiter daemon install
      After an upgrade:
        conduiter daemon restart
      Before you uninstall, if it is a service:
        conduiter daemon uninstall
    EOS
  end

  test do
    assert_equal "conduiter #{version}", shell_output("#{bin}/conduiter --version").strip
    assert_equal "conduiterd #{version}", shell_output("#{libexec}/conduiterd --version").strip
    ENV["CONDUITER_HOME"] = testpath
    assert_match "not running", shell_output("#{bin}/conduiter status 2>&1", 3)
  end
end
