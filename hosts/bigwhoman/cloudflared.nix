# SSH into this machine through a Cloudflare Tunnel (no port forwarding needed).
# One-time setup, then fill in tunnelId and hostname below and rebuild:
#   cloudflared tunnel login
#   cloudflared tunnel create desktop          # prints the tunnel UUID
#   cloudflared tunnel route dns desktop <hostname>
#   sudo install -Dm600 ~/.cloudflared/<UUID>.json /var/lib/cloudflared/<UUID>.json
# Client side (~/.ssh/config):
#   Host desk
#     HostName <hostname>
#     User bigwhoman
#     ProxyCommand cloudflared access ssh --hostname %h
{ pkgs, lib, ... }:

let
  tunnelId = "f5c3cc33-6246-40b4-a6e5-6d2e9b89c6e5"; # e.g. "6ff42ae2-765d-4adf-8112-31c55c1551ef"
  hostname = "ssh.bigwhoman.ca";
in
{
  environment.systemPackages = [ pkgs.cloudflared ];

  services.cloudflared = lib.mkIf (tunnelId != null) {
    enable = true;
    tunnels.${tunnelId} = {
      credentialsFile = "/var/lib/cloudflared/${tunnelId}.json";
      ingress.${hostname} = "ssh://localhost:22";
      default = "http_status:404";
    };
  };
}
