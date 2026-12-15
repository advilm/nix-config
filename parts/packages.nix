{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages = {
      neovim = (inputs.nvf.lib.neovimConfiguration {
        inherit pkgs;
        modules = [../packages/neovim];
      }).neovim;
      notify-call = pkgs.callPackage ../packages/notify-call {};
    };

    formatter = pkgs.writeShellApplication {
      name = "nix3-fmt-wrapper";

      runtimeInputs = [
        pkgs.alejandra
        pkgs.fd
      ];

      text = ''
        # Find Nix files in the tree and format them with Alejandra
        fd "$@" -t f -e nix -x alejandra -q '{}'
      '';
    };
  };
}
