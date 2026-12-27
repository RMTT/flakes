{ pkgs, ... }: {
  home.packages = with pkgs; [
    jq
    zellij
    nh
    kubectl
  ];
}
