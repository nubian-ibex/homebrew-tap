# SPDX-FileCopyrightText: 2026 amivuln contributors
# SPDX-License-Identifier: CC0-1.0
class Amivuln < Formula
  desc "Backport-aware CVE check for binaries, services and packages on this host"
  homepage "https://github.com/nubian-ibex/amivuln"
  url "https://github.com/nubian-ibex/amivuln/releases/download/v1.12.0/source.tar.gz"
  sha256 "169fb709c87aaa7527503323fd7d67b46639a3c40d84e80753285c0e73fe6b2a"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on "rust" => :build
  depends_on :linux

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/amivuln")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/amivuln --version")
  end
end
