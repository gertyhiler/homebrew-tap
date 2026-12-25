class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.20.0/wh_0.20.0_darwin_arm64.tar.gz"
      sha256 "70fd9dd5c16584988684738b160434cbd477c6224934e28c605deb12ec7855c8"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.20.0/wh_0.20.0_darwin_amd64.tar.gz"
      sha256 "186888ee5d2ed30c270db918206ca63280384a52901837f4cbd421534011f074"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.20.0/wh_0.20.0_linux_arm64.tar.gz"
      sha256 "6b4b09e8e0dbe36f3d24c241b088af7c66260e37b573613c7da1fe8209e4bb5f"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.20.0/wh_0.20.0_linux_amd64.tar.gz"
      sha256 "0605b44a773103b7980a46f11b0479f1653355d1fb18d235186822ad2b8ac71c"
    end
  end

  def install
    bin.install "wh"
    fish_completion.install "wh.fish"
    pkgshare.install "examples"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wh --version").strip
    assert_match "worktree", shell_output("#{bin}/wh --help")
    assert_match "purge", shell_output("#{bin}/wh completion fish")
    ENV["WH_HOME"] = (testpath/"registry").to_s
    studio = pkgshare/"examples/studio"
    system bin/"wh", "attach", studio/".workspace-harness", studio
    inventory = JSON.parse(shell_output("#{bin}/wh workspaces --cwd #{studio} --json"))
    current = inventory.fetch("items").select { |row| row.fetch("current") }
    assert_equal ["studio"], current.map { |row| row.fetch("id") }
    assert_match "services/reservations", shell_output("#{bin}/wh resolve booking --cwd #{studio}")
  end
end
