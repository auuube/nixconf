{ config, lib, ... }:

{
  flake.tmpfiles =
    {
      user ? config.user.username,
      group ? "users",
    }:
    links:
    let
      home = "/home/${user}";
      esc = lib.replaceStrings [ "%" ] [ "%%" ];
      quote = s: ''"${lib.escape [ ''"'' ''\'' ] (esc s)}"'';

      # every directory between $HOME and `dir`, outermost first
      dirsUp = dir: lib.optionals (lib.hasPrefix "${home}/" dir) (dirsUp (dirOf dir) ++ [ dir ]);
      dirs = lib.unique (lib.concatMap (link: dirsUp (dirOf link)) (lib.attrNames links));
    in
    map (d: "d ${quote d} - ${user} ${group} -") dirs
    ++ lib.mapAttrsToList (
      link: target: "L+ ${quote link} - ${user} ${group} - ${esc "${target}"}"
    ) links;
}
