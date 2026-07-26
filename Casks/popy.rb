cask "popy" do
  version "0.1.12"
  sha256 "07a163029fb67221495c99e0f41b8f99e702cef1bb61d9061524d69620a1708b"

  url "https://gitlab.com/takuta98/popy/-/releases/v#{version}/downloads/Popy-#{version}.zip"
  name "Popy"
  desc "Show a Copy button near selected text"
  homepage "https://gitlab.com/takuta98/popy"

  livecheck do
    url "https://gitlab.com/takuta98/popy.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sonoma

  app "Popy.app"

  postflight do
    was_running = system_command("/usr/bin/pgrep", args: ["-x", "Popy"], must_succeed: false).exit_status.zero?
    system_command "/usr/bin/killall", args: ["Popy"], must_succeed: false
    next unless was_running

    system_command "/usr/bin/open", args: ["-a", "#{appdir}/Popy.app"]
  end

  caveats <<~EOS
    Popy requires Accessibility permission to detect selected text.

    Upgrade with:
      brew update && brew upgrade --cask popy
  EOS
end
