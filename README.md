# Cue Niche Marketing

An AI skill that interviews a business owner, then builds a plan to find and attract their best
customers. It works with Claude (Claude Code, the Claude desktop app and claude.ai) and with OpenAI
Codex. Built by [Cue Applications](https://cueapplications.com).

## What it does
1. **Interviews the owner about the business:** what they sell, the result it gets, their price,
   proof and capacity.
2. **Interviews the owner about their customer:** industry, a day in their life, what they want,
   what keeps them stuck, where they hang out and what makes them buy.
3. **Asks 20 structured questions in total**, one part at a time, and digs deeper on thin answers.
4. **Builds a lead plan with Alex Hormozi's *$100M Leads* method:**
   - the value equation
   - a lead magnet
   - the Core Four (warm outreach, content, cold outreach, paid ads)
   - lead getters
   - simple unit economics
   - a 30-day plan

**You get these files:**

| File | What's in it |
|---|---|
| `NICHE-PROFILE.md` | Niche statement, niche test, customer avatar, problem bank |
| `LEAD-PLAN.md` | Offer upgrades, channel ranking, numbers, 30-day plan |
| `LEAD-MAGNET.md` | Title options, outline, opt-in page copy |
| `OUTREACH-SCRIPTS.md` | Warm, cold and follow-up messages |
| `CONTENT-HOOKS.md` | 20 hooks from your customer's own words |

The skill only drafts. It never sends messages, posts or buys ads.

## Install

### Claude Code (recommended: get updates automatically)
In Claude Code, run:
```
/plugin marketplace add cue-applications/cue-niche-marketing
/plugin install cue-niche-marketing@cue-applications
```
To update later, run `/plugin marketplace update cue-applications`.

### Claude desktop app or claude.ai
1. Download `cue-niche-marketing.zip` from the
   [latest release](https://github.com/cue-applications/cue-niche-marketing/releases/latest).
2. In Claude, open **Settings > Capabilities > Skills**, choose **Upload skill**, and pick the zip.
   Code execution must be turned on.

### Codex, or Claude Code without the plugin system
Clone the repo and run the installer. It copies the skill into `~/.claude/skills` and
`~/.codex/skills`.
```
git clone https://github.com/cue-applications/cue-niche-marketing
cd cue-niche-marketing
sh install.sh            # macOS / Linux / Git Bash   (or: sh install.sh codex)
.\install.ps1            # Windows PowerShell          (or: .\install.ps1 -Target codex)
```
To update, run `git pull` and run the installer again. Restart Claude Code or Codex afterwards.

## Use it
Say any of these:
- "Run the niche marketing interview"
- "Help me market my business"
- "Build me a lead plan"

The skill asks whether you're the owner or helping someone. If you're helping someone, it can write
the 20 questions as a message for you to send them. Files are saved to
`niche-marketing/<your-business>/`.

## Testing it for us?
Tell Claude "I'm testing this skill" at the start. At the end it asks 7 quick feedback questions
and saves them to `FEEDBACK.md`. Send that file back to whoever shared this with you, or
[open an issue](https://github.com/cue-applications/cue-niche-marketing/issues).

## Repo layout
```
skills/cue-niche-marketing/     the skill (SKILL.md + references/)
.claude-plugin/                 Claude Code plugin + marketplace manifests
install.sh / install.ps1        copy-install for Claude Code and Codex
CHANGELOG.md, VERSION           release history
```

## Releasing a new version (maintainers)
1. Edit the skill and add an entry to `CHANGELOG.md`.
2. Bump `VERSION` and `"version"` in `.claude-plugin/plugin.json`. They must match.
3. Commit, then tag and push: `git tag v0.2.0 && git push origin main --tags`.
4. The release workflow builds `cue-niche-marketing.zip` and publishes the GitHub release.

## License
MIT - see [LICENSE](LICENSE). Copyright (c) 2026 Cue Applications LLC.

## Credits
The lead-generation framework is a summary, in our own words, of ideas from Alex Hormozi's books
*$100M Offers* and *$100M Leads*. Read them for the full method. This project is not affiliated with
or endorsed by Alex Hormozi or Acquisition.com.

Need the tech side built (website, lead capture, automatic follow-up, booking)?
[Cue Applications](https://cueapplications.com/contact).
