{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  packages = [
    pkgs.mitmproxy
    pkgs.ncurses
  ];

  # Doesn't work in process compose
  processes.mitmproxy = {
    exec = ''
      mitmproxy --mode local --set confdir=. --set cert=ca-combined.pem
    '';
    process-compose = {
      is_tty = true;
      is_elevated = true;
    };
  };

  process.managers.process-compose.tui.enable = true;
}
