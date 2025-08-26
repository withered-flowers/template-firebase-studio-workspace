# To learn more about how to use Nix to configure your environment
# see: https://developers.google.com/idx/guides/customize-idx-env
{ pkgs, ... }: {
  # Which nixpkgs channel to use.
  # channel = "stable-25.05";
  channel = "unstable";
  
  # Use https://search.nixos.org/packages to find packages
  packages = [
    # pkgs.go
    # pkgs.python311
    # pkgs.python311Packages.pip
    # pkgs.nodejs_20
    # pkgs.nodePackages.nodemon
    pkgs.biome
    pkgs.bun
    pkgs.eza
    pkgs.fnm
    pkgs.gh
    pkgs.go
    pkgs.idutils
    # pkgs.python312
    # pkgs.python312Packages.pip
    # pkgs.python312Packages.google-ai-generativelanguage
    # pkgs.python312Packages.tkinter
    pkgs.nodejs_22
    # pkgs.starship
    # pkgs.zsh
    # pkgs.zsh-autocomplete
    # pkgs.zsh-autosuggestions
  ];

  # Use this if you want to enable docker
  # services.docker = {
  #   enable = true;
  # };

  # Use this if you want to enable mongodb
  # services.mongodb = {
    # Choose which package to use
    # package = pkgs.mongodb-7_0
    # enable = true 
  # };

  # Use this if you want to enable mysql
  # Default is passwordless root
  # use mysql -u root to create additional users and databases
  # services.mysql = {
  #   package = pkgs.mysql180;
  #   enable = true;
  # };

  # Use this if you want to enable postgres
  services.postgres = {
    # Use this if you want to add extensions for postgres
    # https://firebase.google.com/docs/studio/devnix-reference#servicespostgresextensions
    # extensions = [];
    enable = true;
    enableTcp = true;
  };

  # Use this if you want to enable Google Pub/Sub Emulator
  # services.pubsub = {
  #   port = 8085;
  #   project-id = "idx-pubsub-emulator";
  #   enable = true;
  # };

  # Use this if you want to enable Google Spanner Emulator
  # services.spanner = {
  #   fault-injection = false;
  #   grpc-port = 9010;
  #   rest-port = 9020;
  #   enable = true;
  # };
  
  # Sets environment variables in the workspace
  env = {};
  
  # Sets idx related configuration in the workspace
  idx = {
    # Search for the extensions you want on https://open-vsx.org/ and use "publisher.id"
    extensions = [
      "aaron-bond.better-comments"
      "alexcvzz.vscode-sqlite"
      "apollographql.vscode-apollo"
      "astro-build.astro-vscode"
      "biomejs.biome"
      "bradlc.vscode-tailwindcss"
      "davidanson.vscode-markdownlint"
      "eamodio.gitlens"
      "esbenp.prettier-vscode"
      "expo.vscode-expo-tools"
      "formulahendry.auto-close-tag"
      "github.github-vscode-theme"
      "golang.go"
      "gruntfuggly.todo-tree"
      "hashicorp.terraform"
      "humao.rest-client"
      "ms-python.debugpy"
      "ms-python.python"
      "ms-vscode.js-debug"
      "oxc.oxc-vscode"
      "pkief.material-icon-theme"
      "prisma.prisma"
      "qwtel.sqlite-viewer"
      "redhat.vscode-yaml"
      "unifiedjs.vscode-mdx"
      "usernamehw.errorlens"
      "wallabyjs.console-ninja"
      "wix.vscode-import-cost"
      "yzhang.markdown-all-in-one"
    ];

    # Enable previews
    previews = {
      enable = false;
      previews = {
        # web = {
        #   # Example: run "npm run dev" with PORT set to IDX's defined port for previews,
        #   # and show it in IDX's web preview panel
        #   command = ["npm" "run" "dev"];
        #   manager = "web";
        #   env = {
        #     # Environment variables to set for your server
        #     PORT = "$PORT";
        #   };
        # };
      };
    };

    # Workspace lifecycle hooks
    workspace = {
      # Runs when a workspace is first created
      onCreate = {
        # Example: install JS dependencies from NPM
        # npm-install = "npm install";
        # Open editors for the following files by default, if they exist:
        default.openFiles = [];
      };
      # Runs when the workspace is (re)started
      onStart = {
        # Example: start a background task to watch and re-build backend code
        # watch-backend = "npm run watch-backend";
      };
    };
  };
}
