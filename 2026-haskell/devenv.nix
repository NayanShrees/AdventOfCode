{
  pkgs,
  config,
  ...
}:
let
  state = config.devenv.state;
in
{
  languages.haskell = {
    enable = true;
    stack.enable = false;
    lsp.enable = false;
    package = pkgs.haskellPackages.ghcWithPackages (hpkgs: [
      hpkgs.hspec
      hpkgs.hspec-discover
    ]);
  };

  env = {
    CABAL_DIR = "${state}/cabal";
    HIE_BIOS_CACHE_DIR = "${state}/hie-bios";
  };

  packages = [
    pkgs.haskell-language-server
    pkgs.haskellPackages.cabal-gild
    pkgs.haskellPackages.fourmolu
  ];
}
