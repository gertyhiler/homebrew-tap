class Projects < Formula
  desc "Fuzzy picker for local and SSH Git repositories and worktrees"
  homepage "https://github.com/gertyhiler/projects"
  url "https://github.com/gertyhiler/projects/releases/download/v0.3.2/projects-0.3.2.tar.gz"
  sha256 "1955ed406facb0b66ab5b9fc8866c6e86b129c4b422f5b577b1596c2586e4fc0"
  license "MIT"

  depends_on "fzf"
  depends_on "git"
  depends_on "python@3.14"

  def install
    libexec.install "projects.py", "projects_ui.py"
    pkgshare.install "config.example.json"
    (bin/"p").write <<~SH
      #!/bin/sh
      export PATH="#{Formula["fzf"].opt_bin}:#{Formula["git"].opt_bin}:$PATH"
      exec "#{Formula["python@3.14"].opt_bin}/python3.14" "#{libexec}/projects.py" "$@"
    SH
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/p --version").strip
    (testpath/"config.json").write('{"roots":[],"remotes":[]}')
    ENV["PROJECTS_CONFIG"] = testpath/"config.json"
    assert_equal "[]", shell_output("#{bin}/p --json --local").strip
  end
end
