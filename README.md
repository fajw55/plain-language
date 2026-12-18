# plain-language

Agent skills for plain communication and documentation. Each skill is a folder under `skills/` with a `SKILL.md`.

- `plain-writing` removes AI writing patterns from all text: chat, files, commits, PRs and messages. It always applies.
- `easy-reading` shapes chat replies for a user who reads long text slowly: the answer comes first, steps are numbered, side issues wait, and text to copy comes without quote bars. It always applies to chat replies and works together with `plain-writing`.

## Install

Claude Code:

```
/plugin install plain-language --marketplace fajw55/plain-language
```

claude.ai: Customize, Plugins, Add, Add marketplace, Add from a repository, then `fajw55/plain-language`.

Codex, Devin and Gemini CLI read skill folders from `~/.agents/skills`. From the repo folder, link each skill there:

```
ln -s "$PWD/skills/plain-writing" ~/.agents/skills/plain-writing
ln -s "$PWD/skills/easy-reading" ~/.agents/skills/easy-reading
```

## Changes

Run `bash check.sh` after each change. It checks the mechanical rules of both skills.

## Sources

The skills are a rewrite, not a copy. Each source was last reviewed at the commit below. The next review reads only upstream changes since that commit.

- unslop by Lauren Tan, at `2f87c85`: https://github.com/cursor/plugins/tree/2f87c85/pstack/skills/unslop
- i-have-adhd by Ayoub Ghriss, at `5a9244e`: https://github.com/ayghri/i-have-adhd/tree/5a9244e/skills/i-have-adhd

Both are MIT licensed. Their license texts are in `NOTICE.md`. `plain-writing` draws on unslop, and `easy-reading` on i-have-adhd.

## License

MIT, see `LICENSE`. The upstream copyright notices stay in `NOTICE.md`, as their MIT licenses require.
