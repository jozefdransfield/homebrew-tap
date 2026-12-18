class Appropos < Formula
  desc "Checks which installed apps have updates"
  homepage "https://github.com/jozefdransfield/appropos-cli"

  if Hardware::CPU.arm?
    url "https://github.com/jozefdransfield/appropos-cli/releases/download/v0.2.5/appropos-macos-aarch64"
    sha256 "50b648ffa5e861a2843e5c03eaf93697d28afdedaef03105c2e7be728d550d3c"
  else
    url "https://github.com/jozefdransfield/appropos-cli/releases/download/v0.2.5/appropos-macos-x86_64"
    sha256 "58b013b02eb9038969dc3011080f10d9d8fa00370d4056ebb9eb1d1f2c133ccc"
  end

  depends_on :macos

  def install
    bin.install Dir["appropos-macos-*"].first => "appropos"
  end

  test do
    assert_match "appropos #{version}", shell_output("#{bin}/appropos --version")
  end
end
