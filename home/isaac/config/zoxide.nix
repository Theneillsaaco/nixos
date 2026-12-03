{
  # `cd` learns your directories: `cd nixos` jumps to /etc/nixos from anywhere.
  # If the path exists, it works just like the usual `cd` command.
  programs.zoxide = {
    enable = true;
    options = [ "--cmd cd" ];
  };
}
