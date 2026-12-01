class Navcd < Formula
  desc "Terminal file browser that takes your shell to the folder you end on"
  homepage "https://github.com/njaal0/CLIFileDirectory"
  url "https://github.com/njaal0/CLIFileDirectory.git",
      tag:      "v0.4.0",
      revision: "fb1de0320a55219e45f797c64e4b9dad5963a025"
  license "MIT"
  head "https://github.com/njaal0/CLIFileDirectory.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/navcd"
  end

  def caveats
    <<~EOS
      To get started, run: navcd
      The first time, it offers to add itself to your shell.

      Before uninstalling, remove it from your shell with:
        navcd --uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/navcd --version")
  end
end
