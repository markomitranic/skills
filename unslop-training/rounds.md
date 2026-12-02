# Unslop training rounds

## Round 1: report a change (voice skill moved to Pocket TTS)

Draft:

> The voice skill now runs on Pocket TTS with the Alba voice, committed as `33a5cbc` in `~/.claude/skills`.
>
> What changed in `voice/speak.py`:
>
> - The dependency is `pocket-tts>=4.0` plus torch, not `kokoro-onnx`. On Linux, torch comes from the PyTorch CPU-only index, so the uv environment is about 1 GB. The default CUDA build would make it about 6 GB.
> - The model download code is gone. That was the part that fetched two files (about 350 MB) from a GitHub release into `~/.cache/claude-voice/models`. Pocket TTS now gets its model from Hugging Face the first time it runs.
> - Alba is hardcoded. I removed the `--voice` and `--speed` flags and argparse with them, so the script just reads text from stdin. Anything that still passes those flags will now fail.
>
> The output hasn't changed. It's still a 64k mono MP3 made with ffmpeg in the temp folder, with a caption `.txt` next to it, and the script prints the MP3 path. `SKILL.md` now names Pocket TTS and says the install is about 1 GB.
>
> I tested it once on this box, CPU only. A short sentence took about 4 seconds on the first warm run. The very first run took longer because it also downloaded the model. Long replies will take noticeably longer, but the voice note is meant to be a short version of the reply anyway, so I think that's fine.
>
> If the 4 seconds starts to bother you, the next step would be to start generating while the written reply is still streaming. I wouldn't do it until it actually gets annoying.

Rewrite:

> The voice skill now runs on Pocket TTS with the Alba voice, committed as `33a5cbc` in `~/.claude/skills`.
>
> What changed in `voice/speak.py`:
>
> - We used torch with PyTorch CPU-only index at ~1 GB size. The default CUDA build would make it about 6 GB.
> - The model download code is gone. Pocket TTS now gets its model directly from Hugging Face the first time it runs.
> - Alba is hardcoded as a voice and the script just reads text directly from stdin.
>
> The output hasn't changed. It's still a 64k mono MP3 made with ffmpeg in the temp folder, with a caption `.txt`.
>
> I tested it once on this box. A short sentence took about 4 seconds on the first warm run. Long replies will take noticeably longer, but the voice note is meant to be a short version of the reply anyway, so I think that's fine.
>
> If the 4 seconds starts to bother you, the next step would be to start generating while the written reply is still streaming. I wouldn't do it until it actually gets annoying.

Changes:

- Cut "the dependency is pocket-tts, not kokoro-onnx". He asked for the swap, so restating it is noise. Kept only the part he didn't know: the 1 GB vs 6 GB size.
- Cut what the old download code did (two files, 350 MB, cache path). Describing removed code tells him nothing he'll use.
- Cut the removed flags, argparse and the claim that old callers fail (which was also wrong). Kept the one usable fact: text goes in on stdin.
- Cut "the script prints the MP3 path", "next to it" and the SKILL.md update. Housekeeping he'd assume.
- Cut "CPU only" and "the very first run took longer because it downloaded the model". Both follow from what's already said.
- Kept the opinion and the "next step, but not yet" ending untouched. Those worked.

Lessons (single round, tentative):

- Report a change by what he'll notice, not as an inventory of edits. Skip old behavior, housekeeping, and anything that follows from his own request.

Skill changes:

- Extended the "he was there" rule to cover what he asked for and what he'd infer.
- Added a rule for reporting changes: what's different to use, what it costs, how it ran.

## Round 2: recommend one of two (Betterleaks vs TruffleHog for the PR gate)

Draft:

> Go with Betterleaks. It matches everything on your list, and TruffleHog's main advantage is the one thing you said you don't need.
>
> Why:
>
> - **Offline.** Betterleaks makes no network calls by default. TruffleHog's value comes from verification, and verification means sending every key it finds from CI to AWS, Stripe and so on. Turn that off and you get a noisier scanner.
> - **Catches generic secrets.** A DB password in a connection string is probably the most common leak in a company your size. Betterleaks catches it with entropy checks. TruffleHog mostly doesn't, because no provider detector matches it.
> - **Fast and cheap.** 2.4s for the whole Rails history, and a PR diff is far smaller than that. Both tools are free, so cost isn't a factor.
>
> The downsides are real but small. It's young (about 3k stars) and funded by a vendor. It's also MIT and the same author who wrote Gitleaks, so if it dies we fork it or switch, and the action is the only place that knows which scanner runs. The missing official action costs about 5 lines of curl. Pin the version and check the SHA-256 of the binary so a compromised release can't run in every repo in the org.
>
> Two things in the gate design need fixing, or anyone can get past it:
>
> 1. **Run with `--no-allow-signatures`.** Without it, anyone can add a `betterleaks:allow` comment next to the secret and the PR goes green with no review.
> 2. **Put `.betterleaksignore` in CODEOWNERS** and require code owner review in branch protection. Otherwise the PR author adds the hash and approves their own finding. With CODEOWNERS, "someone approves" means a named person or team actually signs off.
>
> One thing to set expectations on: the gate blocks the merge, not the push. Once the PR exists, the secret is already in GitHub on that branch. For real credentials the fix is still to rotate the key. Rewriting the branch doesn't remove it from GitHub.
>
> A feature suggestion that would make it feel a lot nicer: have the action post a PR comment for each finding with the file, line, rule and the exact line to paste into `.betterleaksignore` (the hash, never the secret itself). Then dealing with a false positive takes 30 seconds and nobody has to read docs.

Rewrite:

> Go with Betterleaks, because it matches everything on your list.
> TruffleHog's main advantage is {???}.
>
> Why:
>
> - **Offline.** No network calls by default. TruffleHog's value comes from verification, and verification means sending every key it finds from CI to AWS, Stripe and so on.
> - **Catches generic secrets.** Betterleaks finds stuff that looks like tokens/secrets with regex. TruffleHog uses precise providers for individual vendors and would likely miss less known vendors.
> - **Fast and cheap.** Looks only at the PR diff, and even then, its lightning-fast. Benchmark: 2.4s for the whole Rails history.
>
> Keep in mind that it's young (about 3k stars) and funded by a vendor.
>
> I propose two changes to our CI check design, otherwise anyone could get past it:
> 1. `--no-allow-signatures` Without it, anyone can add a `betterleaks:allow` comment next to the secret and the PR goes green with no review.
> 2. `.betterleaksignore` in CODEOWNERS to explicitly require a code owner review.
>
> WARNING: the CI check will block the merge, not the push. Once the PR exists, the secret is already in GitHub on that branch. For real credentials the fix is still to rotate the key. Rewriting the branch doesn't remove it from GitHub.

Changes:

- Joined "go with X" and the reason into one sentence with "because".
- Replaced "the one thing you said you don't need" with a {???} placeholder. The draft pointed back at an earlier message instead of naming the thing (verification). He couldn't tell what it meant on a first read.
- Offline: cut "Betterleaks makes" (the heading carries the subject) and "turn that off and you get a noisier scanner". One fact per bullet.
- Generic secrets: swapped a guessed stat (DB passwords are probably the most common leak at your size) for the mechanism: regex for anything token-shaped vs per-vendor detectors that miss unknown vendors.
- Fast: cut "both tools are free, so cost isn't a factor". Added that it only scans the PR diff.
- Downsides: kept only the fact (young, vendor-funded) as "keep in mind". Cut the hedge ("real but small"), the fork-it reassurance, the curl line count and the SHA pinning advice.
- "Two things need fixing" became "I propose two changes to our CI check design". Owned it as a proposal, and called it "CI check" rather than "gate".
- Numbered items lost their bold and most of their explanation. CODEOWNERS item went from three sentences to one.
- "One thing to set expectations on" became a plain "WARNING:" label.
- Cut the feature suggestion entirely. Off the question.

Lessons:

- Length again (2nd round, now a lesson): each point keeps its one carrying fact. Drafts pad with supporting sentences, reassurance and side advice.
- Name the thing instead of pointing back at it (tentative).
- Explain the mechanism instead of guessing frequency (tentative).
- Unasked extras get cut from a focused answer (tentative; the round 1 "next step" line survived because it was one short line about the same topic).

Skill changes:

- Added "one carrying fact per point" and "stay on what he asked" under How a reply goes.
- Added "name the thing itself" under Sentences.
- Added "back a claim with how it works" under Explaining.
- Added two lines of the rewrite as a voice sample of a recommendation.
