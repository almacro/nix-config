{ pkgs, lib, ... }:
{
  home.packages = with pkgs; [
    # Document conversion / typesetting
    pandoc
    tectonic # lightweight LaTeX/PDF engine for pandoc

    # Diagrams
    mermaid-cli # provides mmdc
    graphviz
    plantuml

    # PDF tooling
    poppler-utils
    qpdf

    # Plotting
    gnuplot
  ];

  # Point the npm-installed mermaid-filter at the nix-managed mmdc.
  home.sessionVariables.MERMAID_FILTER_CMD_MMDC = "${pkgs.mermaid-cli}/bin/mmdc";

  # macOS: nixpkgs chromium is Linux-only, so mmdc's puppeteer has no bundled
  # browser and only sometimes auto-finds one. Pin it to the system Google
  # Chrome. (On Linux the nix mermaid-cli supplies its own chromium — leave it.)
  home.sessionVariables.PUPPETEER_EXECUTABLE_PATH = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome";
}
