class Conduiter < Formula
  desc "Send files straight from one computer to another"
  homepage "https://conduiter.com"
  version "0.1.5"
  license :cannot_represent # not open source

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://conduiter.com/download/cli/conduiter-#{version}-macos-arm64.tar.gz"
      sha256 "b0e5868005990c56537d8a32fd3cba0747fe7567ec986a6f89f7b8060f959d73"
    end
  end

  on_linux do
    on_intel do
      url "https://conduiter.com/download/cli/conduiter-#{version}-linux-x86_64.tar.gz"
      sha256 "405e568b1fd524cf76e802a6b19f4c0abdc0a7db7f16e2b2a9702dc52c929f3c"
    end
    on_arm do
      url "https://conduiter.com/download/cli/conduiter-#{version}-linux-arm64.tar.gz"
      sha256 "e7991da3642f27417b49e4856787d6bb4c78c7935281d6dc8a196e912087ac99"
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
