class GerbilSchemeStaging < Formula
  desc "Opinionated dialect of Scheme designed for Systems Programming (staging)"
  homepage "https://cons.io"
  url "https://git.cons.io/mighty-gerbils/gerbil.git",
      revision: "c1fb02e2db7ed6da254565e40a68376e56ff7e05"
  version "0.19-dev.189"
  license any_of: ["LGPL-2.1-or-later", "Apache-2.0"]

  bottle do
    root_url "https://github.com/mighty-gerbils/homebrew-gerbil/releases/download/gerbil-scheme-staging-0.19-dev.189"
    sha256 arm64_sequoia: "ed129eb9fe6a759d81f598d4140c2dab7c3575d0d7ccf379f5e961b0d35ca847"
    sha256 x86_64_linux: "19f10cf79f914c48385a45440519add916b6bae34eed4a335c599d3e557838bd"
  end

  depends_on "pkgconf" => :build
  depends_on "openssl@4"

  uses_from_macos "sqlite"
  uses_from_macos "zlib"

  conflicts_with "gerbil-scheme", because: "both install the same programs"
  conflicts_with "gerbil-scheme-with-ssl", because: "both install the same programs"
  conflicts_with "gerbil-scheme-staging-with-ssl", because: "both install the same programs"

  def install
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

    # pkgconf gives the directory of one version of a library, and that goes with
    # an upgrade of the library: gxc -exe has to link after that too.
    Dir[home/"lib/static/*.ldd"].each do |file|
      inreplace file, %r{#{Regexp.escape(HOMEBREW_CELLAR.to_s)}/([^/]+)/[^/]+}, "#{HOMEBREW_PREFIX}/opt/\\1",
                audit_result: false
    end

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
