class GerbilScheme < Formula
  desc "Opinionated dialect of Scheme designed for Systems Programming"
  homepage "https://cons.io"
  url "https://git.cons.io/mighty-gerbils/gerbil/releases/download/v0.19/gerbil-v0.19.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license any_of: ["LGPL-2.1-or-later", "Apache-2.0"]
  head "https://git.cons.io/mighty-gerbils/gerbil.git", branch: "master"

  livecheck do
    url :head
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "pkgconf" => :build

  uses_from_macos "sqlite"
  uses_from_macos "zlib"

  on_macos do
    on_arm do
      depends_on "openssl@4"
    end
    # Homebrew has no bottles for Intel anymore. With an OpenSSL of its own the
    # bottle needs no other package. It's shared, because several modules of
    # Gerbil link with it and have to use the same one.
    on_intel do
      resource "openssl" do
        url "https://github.com/openssl/openssl/releases/download/openssl-4.1.1/openssl-4.1.1.tar.gz"
        sha256 "cb6a1080edd2f71fd0cf785d57df479fe67998aa166151f407cb50e50db8fc62"
      end
    end
  end

  on_linux do
    depends_on "openssl@4"
  end

  def install
    if OS.mac? && Hardware::CPU.intel?
      openssl = libexec/"openssl"
      resource("openssl").stage do
        # the certificates are those of macOS
        system "./Configure", "darwin64-x86_64-cc", "--prefix=#{openssl}", "--openssldir=/etc/ssl",
                              "--libdir=lib", "shared", "no-tests", "no-apps"
        system "make"
        system "make", "install_dev"
      end
      rm Dir[openssl/"lib/*.a"]
      ENV.prepend_path "PKG_CONFIG_PATH", openssl/"lib/pkgconfig"
    end

    # The build takes its number of jobs from here: make 3.81 of macOS doesn't
    # pass on the number of its -j.
    ENV["GERBIL_BUILD_CORES"] = ENV.make_jobs.to_s
    ENV.deparallelize

    # Gerbil keeps its programs, libraries and sources in one directory, named
    # after its version. gsc and gsi stay in there: Gambit and Ghostscript have
    # programs with those names.
    system "./configure", "--prefix=#{libexec}",
                          "--version-string=v#{version}",
                          "--enable-march="
    system "make"
    system "make", "install"

    home = libexec/"v#{version}"
    bin.install_symlink %w[gerbil gxc gxensemble gxi gxpkg gxprof gxtags gxtest].map { |f| home/"bin"/f }
    elisp.install_symlink home/"share/emacs/site-lisp/gerbil-mode.el"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/gerbil version")
    assert_equal "0123456789", shell_output("#{bin}/gxi -e \"(for-each write '(0 1 2 3 4 5 6 7 8 9))\"")

    # the compiler, and the libraries that executables link with
    (testpath/"hello.ss").write <<~SCHEME
      (import :std/crypto/digest)
      (export main)
      (def (main . args)
        (displayln "hello " (u8vector-length (sha256 (string->utf8 "gerbil")))))
    SCHEME
    ENV["GERBIL_PATH"] = testpath/".gerbil"
    system bin/"gxc", "-exe", "-o", "hello", "hello.ss"
    assert_equal "hello 32\n", shell_output("./hello")
  end
end
