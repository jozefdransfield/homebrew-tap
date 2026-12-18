class Appropos < Formula
  desc "Checks which installed apps have updates"
  homepage "https://github.com/jozefdransfield/appropos-cli"

  # Releases up to 0.2.3 name their files apropos-cli-macos-*; later ones use appropos-macos-*.
  if Hardware::CPU.arm?
    url "https://github.com/jozefdransfield/appropos-cli/releases/download/v0.2.3/apropos-cli-macos-aarch64"
    sha256 "3150631773d9c1d758e395f9c63b6c4d866fc7aad6af53e37bc10db5bbf71eb2"
  else
    url "https://github.com/jozefdransfield/appropos-cli/releases/download/v0.2.3/apropos-cli-macos-x86_64"
    sha256 "6db6688aa9dc664a69d9ecd683c5306ecac4abc4d9bb8847fbf484f3b63ea58d"
  end

  depends_on :macos

  def install
    bin.install Dir["*-macos-*"].first => "appropos"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/appropos --version")
  end
end
