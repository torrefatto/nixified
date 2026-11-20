{ lib, ...}:
{
  programs.ssh.settings = {
      "*" = {
        ControlMaster = lib.mkForce "auto";
        ControlPersist = lib.mkForce "1800";
        ControlPath = lib.mkForce "~/.ssh/sockets/%C";
        IdentityAgent = "/Users/leonardo.barcaroli/.gnupg/S.gpg-agent.ssh";
        SetEnv.TERM = "xterm";
      };

      "koyeb-bastion" = {
        HostName = "ssh-bastion";
        User = "leonardo";
        ProxyCommand = "gcloud compute start-iap-tunnel ssh-bastion %p --listen-on-stdin --project prod-d1337e0f --zone europe-west1-b --verbosity=error";
        ServerAliveInterval = 30;
      };

      "*.infra.prod.koyeb.com *.infra.staging.koyeb.com mirror01.koyeb.com" = {
        ProxyJump = "koyeb-bastion";
      };

      "github.com" = {
        ControlMaster = lib.mkForce "auto";
        ControlPersist = lib.mkForce "1800";
        ControlPath = lib.mkForce "~/.ssh/sockets/github";
        IdentityAgent = "/Users/leonardo.barcaroli/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/socket.ssh";
        #IdentitiesOnly = true;
        #IdentityFile = "/Users/leonardo.barcaroli/Library/Containers/com.maxgoedjen.Secretive.SecretAgent/Data/PublicKeys/7726bfd8aab131cd6e1fcecf3d915645.pub";
        SetEnv.TERM = "xterm";
      };
    };
}
