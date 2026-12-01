# Written by tools/release/formula.sh of XJOC/marsa from the signed SHA256SUMS
# of v0.4.0. Do not edit it by hand: run the script again.
class Marsa < Formula
  desc "Local PHP and Node development: runtimes, .test sites with HTTPS, databases"
  homepage "https://github.com/XJOC/marsa"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/XJOC/marsa/releases/download/v0.4.0/marsa-0.4.0-darwin-arm64.tar.gz"
      sha256 "8789fdcd42807cc5f2e1046d5888d925818ea179408b1fb1a88d7d35dd94a923"
    end
    on_intel do
      url "https://github.com/XJOC/marsa/releases/download/v0.4.0/marsa-0.4.0-darwin-x64.tar.gz"
      sha256 "243ce7deb0a0dce609b0ed7403e41ba9cbea900d80a84c4790a81d1b16a95d26"
    end
  end

  depends_on :macos

  def install
    # marsa-tray ships when the build made it.
    programs = %w[marsa marsad marsa-shim marsa-helper marsa-gui marsa-tray].select { |name| File.exist?(name) }
    libexec.install programs
    # Scripts that run the programs from opt, not symlinks: each program finds
    # the others in its own folder, and that folder must stay the same after
    # brew upgrade. marsa setup refuses to run a marsa-helper that is a link.
    users = %w[marsa marsa-gui marsa-tray] & programs
    bin.write_exec_script users.map { |name| opt_libexec/name }
  end

  def caveats
    <<~EOS
      Marsa keeps its runtimes, sites, and shims (php, node, composer) in
        ~/Library/Application Support/dev.marsa.Marsa

      Put its shims first in your PATH: add this line at the end of ~/.zshrc,
      then open a new terminal.
        export PATH="$HOME/Library/Application Support/dev.marsa.Marsa/shims:$PATH"

      Then:
        marsa install php 8.4
        marsa setup     # HTTPS and .test names; asks for your password once

      After brew upgrade marsa: quit the Marsa window and the menu-bar icon,
      then open them again. The next marsa command starts the new daemon.

      Before brew uninstall marsa, run: marsa uninstall --all
      It removes what marsa setup changed (.test names, HTTPS trust, the
      port redirect) and Marsa's start at login.
    EOS
  end

  test do
    assert_match "marsa #{version}", shell_output("#{bin}/marsa --version")
  end
end
