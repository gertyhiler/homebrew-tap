class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.17.0/wh_0.17.0_darwin_arm64.tar.gz"
      sha256 "f25af540ab00eef46a0b41eef6ede04b0519e4866f53a4cb2239efbe07bb3ab2"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.17.0/wh_0.17.0_darwin_amd64.tar.gz"
      sha256 "56286e4db1dfba8b1d9d33030e7693b3286bd3865e1145546fdb904806adfebf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.17.0/wh_0.17.0_linux_arm64.tar.gz"
      sha256 "92956ed13d51b5d70dbe05987194226b011135b369ca39e99b343dc01b8d0f6b"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.17.0/wh_0.17.0_linux_amd64.tar.gz"
      sha256 "d69cc5261224b743fd8281d917576d6194253375f3740cf2dc97f4128a2dd7fd"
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
