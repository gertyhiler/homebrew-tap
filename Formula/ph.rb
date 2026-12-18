class Ph < Formula
  desc "Audit project workflows and guide agents with an offline handbook"
  homepage "https://github.com/gertyhiler/project-harness"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.1/ph_0.2.1_darwin_arm64.tar.gz"
      sha256 "e895107a5d2f305e7a5b975e8b748bc2bc5ecce01713750f9d9fe709c00547ba"
    end

    on_intel do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.1/ph_0.2.1_darwin_amd64.tar.gz"
      sha256 "3a717987ef1aec7cf61502c2a24ff475d59e53a8e6415930a1ebd250355f7d92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.1/ph_0.2.1_linux_arm64.tar.gz"
      sha256 "bfd0c7f9db434b988baea4403d816a9eb99d105c30729b8ca5331529214beac0"
    end

    on_intel do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.1/ph_0.2.1_linux_amd64.tar.gz"
      sha256 "b28bfdaf2b57f90b1a3f7a26e487cf5e75e8f67573001e2d02c98ea411213df8"
    end
  end

  def install
    bin.install "ph"
  end

  test do
    assert_equal "ph #{version}", shell_output("#{bin}/ph --version").strip
    assert_match "ph guide", shell_output("#{bin}/ph start")
    assert_match "inspector.md", shell_output("#{bin}/ph guide list")
    system bin/"ph", "inspect", testpath
  end
end
