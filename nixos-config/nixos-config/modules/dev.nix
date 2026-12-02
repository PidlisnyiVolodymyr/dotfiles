{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # JavaScript / Node.js (includes npm)
    nodejs

    # Python 3 (includes venv & pip)
    python3
    python3Packages.pip

    # Rust (provides rustup, cargo, rustc)
    rustup

    # Infrastructure as Code / Automation
    terraform
    ansible

    # Build essentials for Rust crates & Python native extensions
    gcc
    pkg-config
  ];
}
