{
  # mpv with every optional feature enabled plus a few scripts
  # (ported from ~/nixos modules/features/mpv.nix)
  # Note: the override rebuilds mpv-unwrapped locally (not in cache.nixos.org).
  flake.modules.nixos.mpv = { pkgs, ... }: {
    nixpkgs.overlays = [
      (final: prev: {
        mpv = prev.mpv.override {
          mpv-unwrapped = prev.mpv-unwrapped.override {
            alsaSupport = true;
            archiveSupport = true;
            cacaSupport = true;
            cddaSupport = true;
            cmsSupport = true;
            drmSupport = true;
            dvdnavSupport = true;
            ffmpeg = final.ffmpeg-full;
            javascriptSupport = true;
            jackaudioSupport = true;
            openalSupport = true;
            pipewireSupport = true;
            pulseSupport = true;
            rubberbandSupport = true;
            sdl2Support = true;
            sixelSupport = true;
            vaapiSupport = true;
            vapoursynthSupport = true;
            vdpauSupport = true;
            vulkanSupport = true;
            waylandSupport = true;
            zimgSupport = true;
          };
        };
      })
    ];

    environment.systemPackages = with pkgs; [
      mpv
      mpvScripts.uosc
      mpvScripts.sponsorblock
      mpvScripts.youtube-chat
      mpvScripts.youtube-upnext
      mpvScripts.webtorrent-mpv-hook
    ];
  };
}
