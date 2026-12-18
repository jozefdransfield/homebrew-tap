class Appropos < Formula
  desc "Checks which installed apps have updates"
  homepage "https://github.com/jozefdransfield/appropos-cli"

  if Hardware::CPU.arm?
    url "https://github.com/jozefdransfield/appropos-cli/releases/download/v0.2.4/appropos-macos-aarch64"
    sha256 "d015195a1031b73f03326dbc26b5c55137bb320330581cbad0d9607d5e653676"
  else
    url "https://github.com/jozefdransfield/appropos-cli/releases/download/v0.2.4/appropos-macos-x86_64"
    sha256 "5124eeaa7faf655c02e92ce3bc22add2831d2fa0e395625c097a1fc16802f3cd"
  end

  depends_on :macos

  def install
    bin.install Dir["appropos-macos-*"].first => "appropos"
  end

  test do
    assert_match "appropos #{version}", shell_output("#{bin}/appropos --version")
  end
end
