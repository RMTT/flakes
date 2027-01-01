{ ... }:
{
  programs.git = {
    enable = true;
    ignores = [
      ".direnv"
      "compile_commands.json"
      ".cache"
    ];
    signing = {
      format = "openpgp";
      signByDefault = true;
      key = "iamrmttt@gmail.com";
      signer = "gpg";
    };
    settings = {
      init.defaultBranch = "main";
      credential."https://github.com".helper = "!/usr/bin/env gh auth git-credential";
      credential."https://gist.github.com".helper = "!/usr/bin/env gh auth git-credential";
      user = {
        name = "RMT";
        email = "iamrmttt@gmail.com";
      };
      pull.rebase = true;
    };
  };

  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = false;
  };
}
