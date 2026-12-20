class Wh < Formula
  desc "Navigate repositories, worktrees and dependencies across agent workspaces"
  homepage "https://github.com/gertyhiler/workspace-harness"
  license "MIT"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.11.1/wh_0.11.1_darwin_arm64.tar.gz"
      sha256 "5a9f831b7c8818168cfa265fce52ecc898edc49261e8cf6386f5d026382d1dff"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.11.1/wh_0.11.1_darwin_amd64.tar.gz"
      sha256 "8686eed1796e18fc561c0bd8f467467d8542a7d94427239dc773df573293e048"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.11.1/wh_0.11.1_linux_arm64.tar.gz"
      sha256 "582398bbf291bf9f13b5b83b4ffc1cf55063d6739ebd231eda413a0cbde9a842"
    end

    on_intel do
      url "https://github.com/gertyhiler/workspace-harness/releases/download/v0.11.1/wh_0.11.1_linux_amd64.tar.gz"
      sha256 "52363312b746ec4828542a4af0eade9d10b04e7563c46d0db0cdb2bf243fb91c"
    end
  end

  def install
    bin.install "wh"
    fish_completion.install "wh.fish"
    pkgshare.install "examples"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wh --version").strip
    assert_match "purge", shell_output("#{bin}/wh completion fish")
    ENV["WH_HOME"] = (testpath/"registry").to_s
    studio = pkgshare/"examples/studio"
    system bin/"wh", "attach", studio/".workspace-harness", studio
    inventory = JSON.parse(shell_output("#{bin}/wh workspaces --cwd #{studio} --json"))
    assert_equal ["studio"], inventory.fetch("items").select { |row| row.fetch("current") }.map { |row| row.fetch("id") }
    assert_match "services/reservations", shell_output("#{bin}/wh resolve booking --cwd #{studio}")
  end
end
