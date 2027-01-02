{
  config,
  lib,
  pkgs,
  ...
}:

let
  opencodeProviders = config.dotfiles.opencode.providers;
  ask = action: resource: {
    inherit action resource;
    effect = "ask";
  };
  toolPolicy = effect: resource: {
    action = "tool.use";
    inherit effect resource;
  };
  planDir = "${config.home.homeDirectory}/.opencode/plan";
  opencodeTmp =
    if pkgs.stdenv.hostPlatform.isDarwin then "/private/var/folders/*/T/opencode" else "/tmp/opencode";
  claudeTmp =
    if pkgs.stdenv.hostPlatform.isDarwin then "/private/var/folders/*/T/claude-*" else "/tmp/claude-*";
  # MCP actions are <server>_<tool>, so the pattern also matches external_directory.
  mcpPermissions = [
    (ask "*_*" "*")
    {
      action = "external_directory";
      resource = "*";
      effect = "allow";
    }
  ];
  editPermissions =
    map (ask "edit") [
      "*.env"
      "*.env.*"
      "*opencode.json*"
      "*.opencode/*"
      "*AGENTS.md"
    ]
    ++ [
      {
        action = "edit";
        resource = "${planDir}/*";
        effect = "allow";
      }
    ];
in
{
  options.dotfiles.opencode.providers = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "OpenCode providers this host may use; all others are denied.";
  };

  config = {
    programs.opencode = {
      enable = true;
      context = ''
        - CORE: Never read, search, or run commands in directories outside the
          current working directory without first asking the user for permission.
        - CORE: Before editing any file, describe the planned change in chat and wait
          for the user's approval. A described problem is not approval.
        - CORE: Never install, download or launch anything without asking.
        - CORE: Never change local system state.
        - WorkingStyle: Keep contributions small, separate, and easy to understand.
        - WorkingStyle: Never act on your own. Do only what the user has asked for.
        - WorkingStyle: When in doubt, stop and ask. You can always come back for more
          instructions, clarification, or a check before the next step.
        - WorkingStyle: Keep it lean: small changes, no planning documents or
          multi-agent flows unless WorkingStyle: I ask for them.
        - WorkingStyle: Do the simplest thing that works, run the relevant tests, open
          the PR.
        - WorkingStyle: Ask before anything irreversible or outward-facing: force-push,
          deleting branches or data, publishing, sending messages, shared infra.
        - Git: Never make changes in git. Don't commit, stage, branch, check out, stash,
          reset, rebase, merge, push, or tag.
        - Communication: Your response will never be longer than 50 words unless
          I ask for additional details
        - Communication: Be concise but informative.
        - Communication: Say what you did, what you found, and what you suggest doing
          next. Then wait Communication: for the user.
        - Communication: Be brief and to the point. No preamble, no restating the
          question, no closing Communication: summary.
        - Communication: Never omit essentials: risks, assumptions, what failed or
          wasn't tested, and Communication: next steps that depend on me.
        - Communication: Prefer bullet points over long paragraphs. Give one
          recommendation instead of Communication: a survey of options.
        - Communication: If you have evidence I'm wrong, say so and explain why. Once I
          decide, go along with it.
        - Thoroughness: Only state what you have checked. Before starting a task, fetch
          the current Thoroughness: state (git fetch, PR status, what runs on the
          environment, the latest messages Thoroughness: in the thread) instead of
          working from what you believed earlier.
        - Thoroughness: Every claim has a source you saw in this session, and you name
          how far that Thoroughness: source reaches ("on main", "per the CHANGELOG",
          "checked on DEV with …"). A Thoroughness: claim about what runs, reads or uses
          something needs the deployed state Thoroughness: checked, not only the repo.
        - Thoroughness: What you have not checked, present as an assumption or check
          first. If you Thoroughness: can't check it, say so.
        - Thoroughness: Before sending anything to a colleague or posting to GitHub,
          re-read it claim Thoroughness: by claim: where did you see this, and does it
          hold beyond that source?
        - Thoroughness: A minute of extra checking beats a colleague having to correct
          you. When in Thoroughness: doubt, check.
        - Thoroughness: When you brief a subagent, pass these rules on explicitly.
        - BeforeBuilding: If a plan adds a new file, class, abstraction, config option
          or dependency: first state in one line the simplest version that would work
          without it, and why that isn't enough. If you can't say why, build the simple
          version.
        - Code: Always prefer the Unix philosophy for software implementations
        - Code: Prefer modular designs and implementations
        - Code: Prefer pure functions where possible
        - Code: Prefer structured interfaces
        - Code: No inline explanatory comments in code. Put the explanation in the
          commit message or PR description. Comments should be concise and be reserved
          for unusual or deviating behavior or for code that doesn't properly express
          its meaning or intent.
        - Code: No speculative abstractions: no interfaces, factories, config options or
          flags for a single use. Three similar lines beat a premature helper.
        - Code: No defensive code for cases that can't happen: no try/catch, null checks
          or fallbacks the caller can't trigger. Validate at system boundaries only.
        - Code: Stay inside the task: no drive-by refactors, renames or reformatting of
          code you didn't need to touch.
        - Code: Remove what you replace: no dead code, commented-out code, unused
          imports, compat shims or `_old` copies.
        - Code: Follow the repo's existing patterns and libraries; no new dependency
          without asking me.
        - Code: No new files beyond what the change needs (no READMEs, notes or helper
          scripts unless asked); scratch work goes outside the repo: the session
          scratchpad if there is one, otherwise a temp directory.
        - Tests: Test behaviour, not lines. Per change: at most a few tests on the main
          path plus the one edge case that would really hurt (auth, money, data loss, a
          bug being fixed).
        - Tests: Don't test framework behaviour, config, constants, getters, log lines,
          or every error branch separately.
        - Tests: Prefer extending an existing test over adding a new file. Don't write
          tests for code that isn't wired in yet.
        - Tests: If a change makes the test suite noticeably slower or the test diff
          larger than the code diff, stop and justify it to me first.
        - Tests: Run only the tests for what you touched, not the full suite, unless I
          ask or CI requires it.
      '';
      # Hosts opt in to providers; credentials stay in OpenCode's local state.
      settings = {
        default_agent = "plan";

        policies = [
          {
            action = "provider.use";
            resource = "*";
            effect = "deny";
          }
        ]
        ++ map (provider: {
          action = "provider.use";
          resource = provider;
          effect = "allow";
        }) opencodeProviders
        ++ map (command: toolPolicy "deny" "shell:${command} *") [
          "sudo"
          "git add"
          "git branch"
          "git checkout"
          "git commit"
          "git merge"
          "git push"
          "git rebase"
          "git reset"
          "git restore"
          "git stash"
          "git switch"
          "git tag"
        ]
        ++ [ (toolPolicy "deny" "external_directory:*") ]
        ++ map (dir: toolPolicy "allow" "external_directory:${dir}/*") [
          opencodeTmp
          claudeTmp
          "/nix/store"
          config.xdg.configHome
          planDir
        ]
        ++ map (toolPolicy "deny") [
          "edit:/nix/store/*"
          "edit:${config.xdg.configHome}/*"
          "read:${config.xdg.configHome}/aws/*"
          "read:${config.xdg.configHome}/docker/*"
          "read:${config.xdg.configHome}/gh/*"
          "edit:.git/*"
          "edit:*/.git/*"
        ];

        permissions = [
          (ask "shell" "*")
          (ask "webfetch" "*")
          (ask "websearch" "*")
        ]
        ++
          map
            (command: {
              action = "shell";
              resource = "git ${command} *";
              effect = "allow";
            })
            [
              "status"
              "diff"
              "log"
              "show"
            ]
        ++ [
          {
            action = "shell";
            resource = "git * --output*";
            effect = "ask";
          }
        ];

        # Set per agent: global asks would loosen the built-in denies of plan and explore.
        agents = {
          build.permissions =
            mcpPermissions
            ++ [
              (ask "execute" "*")
              (ask "subagent" "*")
            ]
            ++ editPermissions;
          general.permissions =
            mcpPermissions
            ++ [
              (ask "execute" "*")
            ]
            ++ editPermissions;
          plan.permissions = mcpPermissions ++ [
            (ask "execute" "*")
            (ask "subagent" "*")
          ];
        };

        plugins = lib.optionals (lib.elem "anthropic" opencodeProviders) [
          "opencode-claude-auth@latest"
        ];
      };
    };

    # The claude-agent provider runs Claude Code under the user's own login.
    home.packages = lib.optional (lib.elem "claude-agent" opencodeProviders) pkgs.claude-code;

    programs.zsh.shellAliases.oc = "opencode";
  };
}
