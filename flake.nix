{
  description = "A static & relocatable distribution of Git";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      git = pkgs.pkgsStatic.git.override (old: {
        svnSupport = false;
        perlSupport = false;
        nlsSupport = false;
        guiSupport = false;
        withManual = false;
        pythonSupport = false;
        withpcre2 = false;
        sendEmailSupport = false;
        withLibsecret = false;
        withSsh = false;
        doInstallCheck = false;
      });

      default = inputs.self.packages.${system}.git;
    }) inputs.nixpkgs.legacyPackages;
  };
}
