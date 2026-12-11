{ config, ... }:

# Goose は CLI / GUI から config.yaml に書き込むため、リポジトリの実ファイルへ直接リンクする。
let
  link = path: config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixfiles/config/goose/${path}";
in
{
  xdg.configFile."goose/config.yaml".source = link "config.yaml";
  xdg.configFile."goose/custom_providers/llamacpp.json".source = link "custom_providers/llamacpp.json";
}
