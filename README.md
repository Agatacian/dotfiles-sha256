# dotfiles

OpenCode instructions and skills, applied with Home Manager.

- `agents/AGENTS.md` → `~/.config/opencode/AGENTS.md`: how the agent works with me
  (a designer who changes only how the app looks; the agent decides the code).
- `agents/skills/` → `~/.agents/skills/`: `full-send` and the skills it uses
  (`sol-loop`, `babysit-pr`, `leaving-pr-comments`).

Apply as the current user:

```bash
nix build --impure .#homeConfigurations.selenge.activationPackage && ./result/activate
```
