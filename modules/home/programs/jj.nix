{ pkgs, ... }:

{
  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = "Matt Dembiczak";
        email = "matt@dembiczak.net";
      };
      "--scope" = [
        {
          "--when".repositories = [ "~/dev/khan" ];
          user.email = "mattdembiczak@khanacademy.org";
        }
      ];
      signing = {
        backend = "ssh";
        behavior = "drop";
        backends.ssh.program = "${pkgs.openssh}/bin/ssh-keygen";
      };
      revsets.git-sign-on-push = "~signed() & mine()";

      aliases.pr = [
        "util"
        "exec"
        "--"
        "fish"
        "-c"
        ''
          argparse --name='jj pr' 'r/revision=' -- $argv
          or exit 2

          if test (count $argv) -ne 1
              echo 'usage: jj pr [-r REVSET] BRANCH < pr.md' >&2
              exit 2
          end
          set -q _flag_revision; or set -l _flag_revision @

          read -l title
          set title (string replace -r '^# ' "" -- "$title")
          if not string match -rq '\S' -- "$title"
              echo 'jj pr: the first line of stdin must contain a PR title' >&2
              exit 2
          end

          set -l branch $argv[1]
          jj git push --remote origin --named "$branch=$_flag_revision" </dev/null
          or exit $status

          "${pkgs.gh}/bin/gh" pr create --head "$branch" --title "$title" --body-file -
        ''
        "--"
      ];
    };
  };
}
