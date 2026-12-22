{ lib, ... }:
let
  sshKeys = [
    "github_jon"
    "gitlab_deploy_key"
    "id_rsa"
    "id_ecdsa"
    "id_ecdsa_personal"
    "server_Luyando"
    "server_phi"
    "server_factorio"
    "server_TallerGanzedo"
    "pve_ganzedo"
    "menagari_server_pve"
    "menagari_srv_01"
    "server_Ganzedo_Backup"
    "luyando_server_nuremberg"
  ];

  # Cuando el nombre en ssh.yaml difiere del archivo destino
  renamedSshKeys = {
    github_ssh_key = "id_ed25519";
    jon_garmilla_storage = "jon.garmilla.storage";
  };

  mkSshSecret = fileName: {
    owner = "dev";
    path = "/home/dev/.ssh/${fileName}";
  };
in
{
  sops = {
    age.keyFile = "/var/lib/sops-nix/key.txt";
    defaultSopsFormat = "yaml";
    defaultSopsFile = ../../secrets/ssh.yaml;

    secrets =
      {
        user_password = {
          sopsFile = ../../secrets/users.yaml;
          neededForUsers = true;
        };

        ssh_config = {
          owner = "dev";
        };
      }
      // lib.genAttrs sshKeys mkSshSecret
      // lib.mapAttrs (_: mkSshSecret) renamedSshKeys;
  };
}
