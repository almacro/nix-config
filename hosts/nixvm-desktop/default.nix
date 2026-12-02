{
  pkgs,
  lib,
  userConfig,
  ...
}:
{
  imports = [
    # Reuse the whole base nixvm system (boot, users, key-only SSH, slim
    # profile, label-based disk layout). This variant only adds the desktop.
    ../nixvm
  ];

  # --- Lightweight desktop for the vfkit GUI window -----------------------
  # vfkit shows the guest via `--gui` + virtio-gpu, which under Apple's
  # Virtualization framework is SOFTWARE-rendered (no 3D accel). So XFCE (X11)
  # over GNOME/KDE — it stays snappy without GPU acceleration. labwc/sway are
  # lighter Wayland alternatives if you prefer.
  services.xserver.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.xkb.layout = "us";

  # Auto-login straight to the desktop. The VM's SSH stays key-only and sudo
  # passwordless (from the base) — this only affects the local GUI session.
  services.displayManager.autoLogin = {
    enable = true;
    user = userConfig.name;
  };

  # virtio-gpu DRM (vfkit's --device virtio-gpu) + 2D accel plumbing.
  boot.kernelModules = [ "virtio_gpu" ];
  hardware.graphics.enable = true;

  # A minimal "frontend" app set.
  environment.systemPackages = with pkgs; [
    firefox
    xfce.xfce4-terminal
  ];
}
