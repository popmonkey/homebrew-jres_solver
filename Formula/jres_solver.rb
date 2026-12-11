class JresSolver < Formula
  desc "JSON.Racing Endurance Schedule Solver"
  homepage "https://github.com/popmonkey/jres_solver_cpp"
  version "3.2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/popmonkey/jres_solver_cpp/releases/download/v3.2.0/jres_solver-v3_2_0-darwin-arm64.tar.gz"
      sha256 "52a7fe5782b96ccd9dab41ad5b81e2e95bd1cf8708aa18c0c95b6009fa76d4d7"
    else
      url "https://github.com/popmonkey/jres_solver_cpp/releases/download/v3.2.0/jres_solver-v3_2_0-darwin-x64.tar.gz"
      sha256 "de5ecfd8a356034f4f953ab6516b9a62b03e3cd5cd8159b194d180bace5c1cae"
    end
  end

  def install
    bin.install "bin/jres_solver", "bin/jres_formatter"
    lib.install "lib/libjres_solver.a"
  end

  test do
    system "#{bin}/jres_solver", "--help"
    system "#{bin}/jres_formatter", "--help"
  end
end
