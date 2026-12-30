class Bribbit < Formula
  desc "Send files straight from one computer to another"
  homepage "https://bribbit.com"
  version "0.1.9"
  license :cannot_represent # not open source

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://bribbit.com/download/cli/bribbit-#{version}-macos-arm64.tar.gz"
      sha256 "dcca4fb840039a67b5bceb1741ab129acda2fcc5543c65fc263823902851822a"
    end
  end

  on_linux do
    on_intel do
      url "https://bribbit.com/download/cli/bribbit-#{version}-linux-x86_64.tar.gz"
      sha256 "ad0e42e3b06a04a2eabe17a74be70c75f0903eaf9f31811b65dd4e02c4ec0fdb"
    end
    on_arm do
      url "https://bribbit.com/download/cli/bribbit-#{version}-linux-arm64.tar.gz"
      sha256 "b6a8244bafeec3d7fa9248babe4f181e29060a1b84376eb97e1e13f7bfc1bf1d"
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
