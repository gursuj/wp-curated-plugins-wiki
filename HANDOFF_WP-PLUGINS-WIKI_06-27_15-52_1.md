# Handoff: WordPress Plugins Wiki — Quartz Site Setup
---

## Summary

The owner is building a public WordPress plugins and tips reference site using Quartz v5. Source material is a braindump subfolder in an existing Obsidian vault. Some of the markdown files were converted from org-mode files, so there might be some remaining org syntax, broken links. Flag these and suggest actions, don't act on them yourself. Need to prevent data loss. The site will be publicly accessible, hosted on Cloudflare Pages or GitHub Pages, with edit-on-GitHub links on each page. No contributing workflow is needed yet. The immediate next task is for an agent to assess the braindump content and propose an information architecture compatible with both Obsidian vault conventions and Quartz's `content/` folder structure.

---

## Work Completed

- [x] Decided on **Quartz v5** as the publishing platform
- [x] Decided to convert org mode files to markdown via AI (not Pandoc — AI gives cleaner output)
- [x] Decided against contributions workflow for now (no CONTRIBUTING.md needed)
- [x] Defined two future skills: `add-wp-plugin` and `audit-wp-plugins`

---

## Key Decisions

| Decision | Rationale |
|----------|-----------|
| Quartz v5 | Only free tool with native wikilinks, hover previews, backlinks, and Obsidian compatibility out of the box |
| Separate vault/folder for the wiki | Avoids polluting existing personal vault with public content; cleaner repo |
| AI conversion for org files | Pandoc output is flat and ugly; AI preserves formatting intent and can emit Obsidian-flavoured callouts |
| Free/trusted plugin preference | Aligns with the owner's existing tooling philosophy |

---

## Task 1 — Content Assessment and Information Architecture

**This is the first thing the next agent should do.**

Read all files in the braindump folder. Then propose a folder/file structure for the Quartz `content/` directory. The proposal should answer:

1. **Categories vs flat list.** Should plugins be grouped by category (e.g. SEO, Performance, Security, Forms, WooCommerce, Developer Tools)? Or by something else (e.g. use case, trust tier)? Recommend based on what the content actually contains.

2. **Plugin-specific files.** Each recommended plugin should probably have its own dedicated `.md` file. Confirm this is appropriate or suggest alternatives (e.g. a single index file per category).

3. **General tips vs plugin notes.** Some notes are plugin-specific; others are general WordPress tips not tied to any plugin. These likely need a separate top-level area (e.g. `tips/` or `guides/` folder). Propose a clean separation.

4. **Index/landing pages.** Suggest whether each category folder should have an `index.md` that lists and briefly describes plugins in that category, with wikilinks to each plugin's file.

5. **Tagging strategy.** Quartz supports frontmatter tags. Propose a tag taxonomy that complements the folder structure (e.g. `#free`, `#security`, `#performance`, `#woocommerce`).

The agent should output a proposed directory tree (not create any files yet) and explain the reasoning. The owner confirms before any files are created.

---

## Skill 1 — `add-wp-plugin`

This skill is to be written once the information architecture is confirmed. Its job: add a single plugin entry to the wiki correctly and completely.

**Trigger phrases:** "add plugin [name]", "add [plugin] to the wiki", "document [plugin]"

**Inputs the user provides:**
- Plugin name
- Why they recommend it (optional — agent can research if missing)
- Any plugin-specific notes or gotchas (optional)

**What the skill does:**

1. Looks up the plugin and gathers:
   - WordPress.org plugin page URL (e.g. `https://wordpress.org/plugins/[slug]/`)
   - Plugin homepage / official site
   - Source code repo (GitHub/GitLab if public) — commit recency, open issue backlog, solo maintainer vs. company/team, and the readme.txt changelog for quiet security fixes that never got a formal CVE
   - WP Hive page (`https://wphive.com/plugins/[slug]/`) — install-count *trend* over time (not just WP.org's static snapshot) and PHP-version compatibility
   - License (GPL-compatible? Free? Freemium? Premium?)

2. Validates the recommendation:
   - Is the plugin still actively maintained?
   - **Vulnerability check — query at least two of the following, not necessarily all of them:**
     - Wordfence Intelligence: `https://www.wordfence.com/threat-intel/vulnerabilities/wordpress-plugins/[slug]`
     - WPScan: `https://wpscan.com/plugin/[slug]/`
     - Patchstack: `https://patchstack.com/database`
     - NVD (nvd.nist.gov) if a specific CVE number is already known
     - PluginVulnerabilities.com (White Fir Design) — worth the extra check for anything touching file uploads or file management
     
     Coverage differs between databases — a plugin absent from one sometimes has an entry in another. Only report "no vulnerabilities found" after checking at least two sources, and even then say so explicitly and note it may reflect low install count/researcher attention rather than a clean bill of health. Also check whether the plugin was ever closed/pulled from the WordPress.org directory (SVN page or directory banner) — a plugin closed for a security issue and later reinstated is a meaningful data point even without a formal CVE.
   - Is there a better, newer alternative that's emerged in the last year or two — not just the long-standing well-known name in the category? And is a long-standing favourite showing signs of enshittification (acquired, monetisation pushed harder, support quality dropped, declining install trend on WP Hive alongside an ownership change)? Research via authentic sources: Reddit discussions, WordPress.org support forums, plugin readmes, WP Tavern (for acquisition/ownership news), and community posts on X/Twitter. Avoid SEO-optimised articles, listicles, and plugin marketing pages.
   - If a better alternative exists, flag it clearly — do not silently substitute.
   - Prefer free over freemium over premium, unless a genuinely needed feature is gated behind the paywall.

3. Creates a plugin file at the correct path in `content/plugins/[category]/[plugin-name].md` with this frontmatter and structure:

```markdown
---
title: [Plugin Name]
tags: [category-tag, free/premium, relevant-tags]
---

## [Plugin Name]

> [One-line description of what it does and why it's recommended]

**Links**
- [WordPress.org](https://wordpress.org/plugins/[slug]/)
- [Official site]([url])
- [Source code]([repo-url]) *(if public)*
- [Vulnerability database record(s)]([url]) *(whichever of Wordfence/WPScan/Patchstack turned up an entry — link at least the one(s) actually checked)*

**Status** (as of [YYYY-MM-DD])
- Active installs: [number]
- Last updated: [date]
- Tested up to WP: [version]
- License: [GPL2/MIT/etc]

## Why I Recommend It

[Owner's reasoning — from input or researched]

## Notes and Tips

[Plugin-specific gotchas, config tips, integration notes]

## Alternatives Considered

| Plugin | Reason not preferred |
|--------|---------------------|
| [Alt] | [Why this one wins] |
```

4. Updates the relevant category index file to include a link to the new page.

5. Reports back: what was added, any concerns found (vulnerabilities, stale maintenance, better alternatives).

**Gotcha:** The skill should always check at least two vulnerability databases (Wordfence + one of WPScan/Patchstack/PluginVulnerabilities.com) even if no known issues are expected — a plugin can be absent from one database and still have a tracked CVE in another. Surface any CVEs even if minor, and apply this to every plugin mentioned in the entry, including alternatives flagged in "Alternatives Considered," not just the one being added.

---

## Skill 2 — `audit-wp-plugins`

This skill runs the validation step from `add-wp-plugin` in bulk across all existing plugin entries.

**Trigger phrases:** "audit all plugins", "check all plugins", "run plugin audit", "are my plugins still recommended?"

**What it does:**

1. Reads all `.md` files under `content/plugins/`.
2. For each plugin file, extracts the plugin slug (from the WordPress.org link in the file).
3. Checks each plugin for:
   - Still on WordPress.org (not removed/closed)?
   - Last updated date — flag if not updated in 12+ months
   - Unpatched CVEs — check at least two vulnerability databases (Wordfence + one of WPScan/Patchstack/PluginVulnerabilities.com), per the source list in `add-wp-plugin`
   - Signs of enshittification since last reviewed — recent acquisition/ownership change (WP Tavern, community threads), declining install trend on WP Hive, or a wave of new complaints about upsell pressure or support quality
   - Better free alternative now available, including newer plugins that may not have existed when the entry was written?
4. Outputs an **audit report** as a new file at `content/_meta/audit-[YYYY-MM-DD].md` with:
   - ✅ Still recommended
   - ⚠️ Needs review (with reason)
   - ❌ No longer recommended (with reason and suggested replacement)
5. Does NOT auto-update plugin files. Flags issues for the owner to action manually or with a follow-up prompt.

**Preference rules for replacement suggestions:**
- Free over freemium over premium
- GPL-licensed preferred
- Higher active install count preferred (signals trust)
- Recently updated (within 6 months ideal, 12 months acceptable)
- No unpatched critical/high CVEs

---

## Repo and Hosting Setup (not done yet)

When ready to scaffold:

1. Clone Quartz: `git clone https://github.com/jackyzha0/quartz.git wordpress-plugins-wiki`
2. `cd wordpress-plugins-wiki && npm i && npx quartz create`
3. Move braindump content into `content/` (after IA is agreed)
4. In `quartz.config.ts`, set:
   - `baseUrl` to the final domain
   - `editLink` to `https://github.com/[username]/[repo]/tree/main/content/`
5. Create `agents.md` at the repo root (see below)
6. Deploy to Cloudflare Pages (preferred) or GitHub Pages
7. GitHub Actions CI for auto-rebuild on push

### agents.md

Create `agents.md` at the repo root. This file is the persistent context document for future agent sessions — it replaces the need to re-read this handoff. After the initial setup is complete, keep it updated as the project evolves.

Seed it with:

```markdown
# agents.md — WordPress Plugins Wiki

## Project
A public reference site for recommended WordPress plugins and tips, built with Quartz v5. Source content lives in `content/`. The site is hosted on [Cloudflare Pages / GitHub Pages] at [URL].

## Stack
- Quartz v5 (static site generator)
- Obsidian (editing interface for `content/`)
- GitHub (source repo + edit links)
- Cloudflare Pages (hosting + CI)

## Content Structure
[Paste the agreed folder/IA structure here once confirmed]

## Key Conventions
- Each plugin has its own `.md` file under `content/plugins/[category]/`
- General tips live under `content/tips/` (or whichever top-level folder was agreed)
- Plugin files follow the template in Skill 1 (`add-wp-plugin`)
- Frontmatter tags follow the agreed taxonomy
- No Pandoc — org mode files converted via AI only

## Skills
- `add-wp-plugin` — adds a single plugin entry; validates against WP.org, Wordfence, and authentic community sources (Reddit, WP forums, plugin readmes, X/Twitter)
- `audit-wp-plugins` — bulk validation of all plugin entries; outputs report to `content/_meta/audit-[YYYY-MM-DD].md`

## Preferences
- Free and GPL-licensed plugins preferred
- Research sources: Reddit, WordPress.org forums, plugin readmes, X/Twitter — avoid SEO articles and plugin marketing pages
- Do not auto-update plugin files during audits; flag issues for owner review

## Repo
- GitHub: `https://github.com/[username]/[repo]`
- Edit link base: `https://github.com/[username]/[repo]/tree/main/content/`
```

---

## Open Questions
- [ ] How many org mode files exist, and do they cross-link to each other? Affects conversion strategy.

---

## Next Steps

**Start here (in order)**
1. Read all files in the content/ folder and produce the IA proposal (Task 1 above)
2. Owner reviews and confirms the proposed structure
3. Convert org mode files to Obsidian-flavoured markdown (use AI, not Pandoc)
4. Scaffold the Quartz repo and move content in
5. Create `agents.md` at the repo root using the template in the Repo Setup section above; fill in the agreed IA structure. also create claude.md pointing to that file
6. Write the `add-wp-plugin` skill (Skill 1 spec above)
7. Write the `audit-wp-plugins` skill (Skill 2 spec above)

**Subsequent**
- Set up Cloudflare Pages deployment
- Configure `editLink` in `quartz.config.ts`
- Decide on custom domain

---

*No `/wrap` needed — this session had no WPC OS memory/log to update. This handoff is the full record.*
