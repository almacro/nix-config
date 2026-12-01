{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ffmpeg-headless # CLI audio/video (mp4 -> gif via palettegen/paletteuse); no GUI deps
    gifsicle # optimise/shrink animated GIFs
  ];
}
