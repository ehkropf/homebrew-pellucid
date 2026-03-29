class Pellucid < Formula
  desc "Native macOS markdown viewer"
  homepage "https://github.com/ehkropf/Pellucid-Markdown-Viewer"
  url "https://github.com/ehkropf/Pellucid-Markdown-Viewer/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "b7a3854603a655eec33cb70ed7793c5c8d65f300f60be8faf6250a113ba105aa"
  license "GPL-3.0-or-later"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"

    app = prefix/"Pellucid.app/Contents"
    (app/"MacOS").mkpath
    (app/"Resources").mkpath

    (app/"MacOS").install ".build/release/Pellucid"
    app.install "Resources/Info.plist"
    (app/"Resources").install "Resources/AppIcon.icns"
    (app/"Resources").install Dir[".build/release/*.bundle"].first
  end

  def caveats
    <<~EOS
      Pellucid.app has been installed to:
        #{prefix}/Pellucid.app

      To link it into /Applications:
        ln -sf #{prefix}/Pellucid.app /Applications/Pellucid.app
    EOS
  end

  test do
    system "swift", "test", "--disable-sandbox"
  end
end
