{
  programs.atuin = {
    enable = true;

    flags = [ "--disable-up-arrow" ];

    settings = {
      style = "compact";
      show_preview = true;
      inline_height = 30;
      update_check = false;
    };
  };
}
