class Daypaw < Formula
  desc "Private activity log for your Mac, with a cat in the menu bar"
  homepage "https://github.com/m-scudder/daypaw"
  url "https://github.com/m-scudder/daypaw/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "379a4cdb6c7fd5fae3ebb8e839b6a44e70803681a6be95ed9e7a092d1a3bf728"
  license "MIT"

  depends_on :macos
  uses_from_macos "swift" => :build

  def install
    %w[cat menu].each { |name| system "swiftc", "-O", "-o", "daypaw-#{name}", "daypaw/#{name}.swift" }
    inreplace "packaging/daypaw", "@ROOT@", opt_libexec
    bin.install "packaging/daypaw"
    libexec.install "daypaw", "daypaw-cat", "daypaw-menu"
  end

  def caveats
    <<~EOS
      Start DayPaw, and again after an upgrade:
        daypaw setup
      Before removing it, stop it with:
        daypaw uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/daypaw --version")
  end
end
