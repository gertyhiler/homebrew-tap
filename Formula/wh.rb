class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.19.0/wh_0.19.0_darwin_arm64.tar.gz"
      sha256 "2d84b3890e0554d8f484b611e74bdba1adbf1a463eacbcfb08dea04f19f4ebc3"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.19.0/wh_0.19.0_darwin_amd64.tar.gz"
      sha256 "780910390ec71327e96e9722a66c517e6060e432518e91c981ef29df1fba72c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.19.0/wh_0.19.0_linux_arm64.tar.gz"
      sha256 "aeaf485781407a1ab33e83817b613fd019c2a132be216b2b61703c16a79d5154"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.19.0/wh_0.19.0_linux_amd64.tar.gz"
      sha256 "fb112eb4e8416742597040acb0c8baf71ebf743af417539b1d76752e4c663edb"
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
