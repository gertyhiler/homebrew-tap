class Ph < Formula
  desc "Audit project workflows and guide agents with an offline handbook"
  homepage "https://github.com/gertyhiler/project-harness"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.3/ph_0.2.3_darwin_arm64.tar.gz"
      sha256 "6c8045190f82f46d323a555efcef2f7807fb0d9937be61a8bf6834c3f9a896e2"
    end

    on_intel do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.3/ph_0.2.3_darwin_amd64.tar.gz"
      sha256 "56aea51f1cf1e90a77099551e60499154dd3f0df4a02bc0078fd28ef0d0f4e2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.3/ph_0.2.3_linux_arm64.tar.gz"
      sha256 "ee238ade082ce8e468b6e2bb89bdc794f8b01b9993ca035ec59e44dda0d081e3"
    end

    on_intel do
      url "https://github.com/gertyhiler/project-harness/releases/download/v0.2.3/ph_0.2.3_linux_amd64.tar.gz"
      sha256 "cf66ec5d00507e4f8f4534712dba9731186ccdfdca73700b8433460928ffdd46"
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
