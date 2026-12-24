class Conduiter < Formula
  desc "Send files straight from one computer to another"
  homepage "https://conduiter.com"
  version "0.1.7"
  license :cannot_represent # not open source

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://conduiter.com/download/cli/conduiter-#{version}-macos-arm64.tar.gz"
      sha256 "f796dab84acd809f5b7afc9d2cdc9a2dbe8e8c39f8e96521d3fe34490078072d"
    end
  end

  on_linux do
    on_intel do
      url "https://conduiter.com/download/cli/conduiter-#{version}-linux-x86_64.tar.gz"
      sha256 "8077f2a099d797883baf9542998e784ed4cc760b8874663772093d7c66d9317a"
    end
    on_arm do
      url "https://conduiter.com/download/cli/conduiter-#{version}-linux-arm64.tar.gz"
      sha256 "8aa50f5bd6886fd78e6fa59defe8814ef4945f4645bf08321ff7491963c018df"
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
