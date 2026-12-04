{ user, links }:
{ lib, ... }:

let
  isComponent =
    name:
    !(builtins.elem name [
      ""
      "."
      ".."
    ])
    && !(lib.hasInfix "/" name);

  destinations = map (
    path:
    if builtins.all isComponent (lib.splitString "/" path) then
      path
    else
      throw "tmpfiles.nix: expected a home-relative path, got ${builtins.toJSON path}"
  ) (builtins.attrNames links);

  # Keep the symlink target stable across generations so `L` never needs to overwrite it.
  etcPath = path: "nixconf/dotfiles/${user}/${path}";

  escape =
    builtins.replaceStrings
      [ "\\" "\"" "%" "\n" "\r" "\t" ]
      [ "\\\\" "\\\"" "%%" "\\n" "\\r" "\\t" ];
in
assert lib.assertMsg (isComponent user) "tmpfiles.nix: expected a user name";
{
  environment.etc = builtins.listToAttrs (
    map (path: {
      name = etcPath path;
      value.source = links.${path};
    }) destinations
  );

  systemd.user.tmpfiles.users.${user}.rules = map (
    path: ''L "%h/${escape path}" - - - - ${escape "/etc/${etcPath path}"}''
  ) destinations;
}
