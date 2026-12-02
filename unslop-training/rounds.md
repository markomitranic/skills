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
