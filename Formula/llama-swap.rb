class LlamaSwap < Formula
  desc "Proxy server for swapping models on llama.cpp"
  homepage "https://github.com/mostlygeek/llama-swap"
  version "284"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mostlygeek/llama-swap/releases/download/v#{version}/llama-swap_#{version}_darwin_arm64.tar.gz"
      sha256 "02fb06ea0c9b1896a1582c32a39abd3117ddee372863c23c75313dde6db2978b"
    end
    on_intel do
      url "https://github.com/mostlygeek/llama-swap/releases/download/v#{version}/llama-swap_#{version}_darwin_amd64.tar.gz"
      sha256 "3d5fecbee70b6767426eb84493933b1e9e7b249af09bdf5be21edb694bdeddf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mostlygeek/llama-swap/releases/download/v#{version}/llama-swap_#{version}_linux_arm64.tar.gz"
      sha256 "22486a22c06a5df651124413868dc11338bf47b6d72ca800ea2d020be54683c0"
    end
    on_intel do
      url "https://github.com/mostlygeek/llama-swap/releases/download/v#{version}/llama-swap_#{version}_linux_amd64.tar.gz"
      sha256 "206d5f22da8846188317d9ab05c387fb46c0ff9aa1e009d425f164de2bb4a4ea"
    end
  end

  def install
    bin.install "llama-swap"
  end

  def post_install
    (etc/"llama-swap").mkpath
    (var/"log").mkpath
  end

  service do
    run [
      opt_bin/"llama-swap",
      "--config", etc/"llama-swap/config.yaml",
      "--listen", "127.0.0.1:7927",
      "--watch-config"
    ]
    environment_variables PATH: std_service_path_env
    keep_alive true
    working_dir var
    log_path var/"log/llama-swap.log"
    error_log_path var/"log/llama-swap.log"
  end

  test do
    system "#{bin}/llama-swap", "--version"
  end
end
