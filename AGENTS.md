# Qray OS project rules

These rules apply to all coding agents working in Eigenfront-Labs/qray-os. Qray OS and Tessryn are separate projects. Keep changes scoped to the requested repository.

## Only the user commits and pushes

Never stage or unstage files, create or amend commits, rewrite history, or push changes. This applies even when asked to commit or push, including through scripts, tools, APIs or other agents. Leave the user's index and history untouched. After editing and checking files, provide a suggested commit message in chat. The user handles all staging, commits and pushes.

## Unapproved AI work stays local

**Concept C (Fold) is the approved Qray OS logo.** Use the monochrome SVGs in `assets/brand/` as the defaults. This approval covers the selected mark and horizontal lockup. The approved wallpapers are Ember (dark), Porcelain (light) and Occultation (lock screen) in `assets/wallpapers/`. The Fold boot animation, its previews, static fallback and Plymouth theme are approved in `assets/boot/`. The 24 system icons in `assets/icons/` are approved as SVGs and as light and dark PNGs at 16, 24, 32 and 48 px. Both Xcursor themes in `assets/cursors/` are approved with a default size of 32 px. Use Qray Ink for light mode and Qray Porcelain for dark mode. The 16 Cosmos V2 WAV files in `assets/sounds/cosmos/` are approved as system sounds. All other candidates stay local pending explicit approval. Choosing a product name, liking a draft or requesting another iteration does not approve publication.

- Create all AI-generated asset candidates and working documents inside the Git-ignored `.local-docs/` directory from the start. Create it locally if absent. Use `.local-docs/brand/` for logos, icons, source artwork and exports, and `.local-docs/research/` for research. Keep PRDs, roadmaps, prompts and draft copy under `.local-docs/` too.
- Until the project owner explicitly approves a specific item for public use, keep it there. Never move, copy, embed, upload, stage, commit, push or publish it outside that directory. Never force-add ignored files or link public documentation to local material. If approval is unclear, keep the item private.
- For non-UI assets approved for publication, copy only the approved deliverable to the agreed public location. Keep alternatives, source drafts and research local. Record the scope of approval in the change description. Update the logo status here when the owner selects an official mark.
- This rule covers drafts and assets. Implement requested source changes and explicitly requested public repository files in their normal locations. Do not promote a private draft into one of those files without approval.

## Screen designs stay local even after approval

Keep all UI mockups, screen designs, screenshots and interactive prototypes under Git-ignored `.local-docs/`. Use `.local-docs/design/ui/drafts/` for new concepts and `.local-docs/design/ui/approved/<screen>/` for approved references. Approval only selects a local reference. Never copy these materials into public assets or source directories, link them from public documentation, or include them in Git, builds or releases. Implement production UI separately.

## Before handing off

- Read CONTRIBUTING.md. Run the applicable checks and report results, including anything skipped or blocked.
- Review `git status --short`, `git diff --check` and `git diff --cached --name-only` without changing the index. Git cannot detect whether an arbitrary file is AI-generated or approved.
- Keep planned features separate from verified behavior. Provide reproducible evidence for performance, compatibility and isolation claims. Never weaken tests to make a change pass.
- Use synthetic data for tests. Keep real accounts, tokens, private profiles and signing keys out of commits and logs.
