class Bribbit < Formula
  desc "Send files straight from one computer to another"
  homepage "https://bribbit.com"
  version "0.1.8"
  license :cannot_represent # not open source

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://bribbit.com/download/cli/bribbit-#{version}-macos-arm64.tar.gz"
      sha256 "685a6d9c514696be664a2bee0932bd3747390cb168e31daa2d2f2894558a4b81"
    end
  end

  on_linux do
    on_intel do
      url "https://bribbit.com/download/cli/bribbit-#{version}-linux-x86_64.tar.gz"
      sha256 "30c466997546b67bdddd6bf1d034fdf3e15f7d860b0879163a7a70c7b78c186a"
    end
    on_arm do
      url "https://bribbit.com/download/cli/bribbit-#{version}-linux-arm64.tar.gz"
      sha256 "a61e29b60f284aae88b5ddcd3bc6d19d1a201cbe565d27507239d20960091e6f"
    end
  end

  def install
    # The agent sits beside the command line, which looks for it there.
    libexec.install "bribbit", "bribbitd"
    bin.install_symlink libexec/"bribbit"
  end

  def caveats
    <<~EOS
      Start and sign in:
        bribbit up            (on a server: bribbit up --server)
      Run it as a service of your user:
        bribbit daemon install
      After an upgrade:
        bribbit daemon restart
      Before you uninstall, if it is a service:
        bribbit daemon uninstall
    EOS
  end

  test do
    assert_equal "bribbit #{version}", shell_output("#{bin}/bribbit --version").strip
    assert_equal "bribbitd #{version}", shell_output("#{libexec}/bribbitd --version").strip
    ENV["BRIBBIT_HOME"] = testpath
    assert_match "not running", shell_output("#{bin}/bribbit status 2>&1", 3)
  end
end
