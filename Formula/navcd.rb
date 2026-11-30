class Navcd < Formula
  desc "Terminal file browser that takes your shell to the folder you end on"
  homepage "https://github.com/njaal0/CLIFileDirectory"
  url "https://github.com/njaal0/CLIFileDirectory.git",
      tag:      "v0.1.1",
      revision: "c5c657016debff57999f13241e09a6ece82d107f"
  head "https://github.com/njaal0/CLIFileDirectory.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(output: bin/"filenav", ldflags: ldflags), "./cmd/filenav"
  end

  def caveats
    <<~EOS
      To add the navcd command to your shell, run this once:
        filenav install
      Then open a new terminal and run: navcd

      Before uninstalling, remove it from your shell with:
        filenav uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/filenav --version")
  end
end
