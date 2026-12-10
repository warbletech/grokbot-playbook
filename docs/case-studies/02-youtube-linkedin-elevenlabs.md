# Case study 2: promotion on YouTube and LinkedIn with the ElevenLabs plugin

## The setup

An ElevenLabs plugin was installed into Grok Bot on 9 Nov 2026. The plugin's skills include text-to-speech, music, sound effects, speech-to-text and dubbing. A dedicated Grok Bot agent ("Elevanlabs") produced narrated videos; a second agent drafted and scheduled LinkedIn posts through Buffer. Videos went to our **TechVox By Warble Engineering** YouTube channel. Voice choices, publish/unlisted decisions and post wording were the founder's.

## What was made (all links from the agents' logs; dates in IST)

| Date (2026) | Piece | Voice (ElevenLabs) | Status / link |
|---|---|---|---|
| 9 to 13 Nov | **Warble Origin Ep. 1: Agentic LLM Ops** (4:14 video from a podcast script, eight branded slides, intro/outro stings) | "Prashant Nair" | Public: <https://youtu.be/Flt2C1JhXq8> |
| 13 to 14 Nov | **Warble Cloud Investor Pitch** (about 3 min, from a nine-slide pitch) | "Neha P" | Unlisted (final cut): <https://youtu.be/A-oC45W04nw> |
| 16 Nov | Four campaign videos built from decks in our marketing repo, plus "How Warble Army Differs" | not recorded in the logs we found | Public: <https://youtu.be/87N92hm-5vo>, <https://youtu.be/qIu3l_oKyOA>, <https://youtu.be/DZiyw0AFsk0>, <https://youtu.be/7poB4A5MFBc>, <https://youtu.be/sYKA_dykV-4> |
| 16 to 21 Nov | **Ruffle MCP quickstart** (3:17 full and 1:16 short, from real `mcp.warbleoss.org` output) for the warbleoss.org demo slot | "Prashant Nair" | Drafts as of 21 Nov; see Case study 1 for the recut |
| 23 Nov | Problem demo v2 (1:17) and journey video (2:31, narrator plus five clips of the founder's own recorded voice, no cloning) | "Ava" (ElevenLabs library voice) | Drafts as of 23 Nov |
| 23 Nov | 30-second vertical Short "Meet warble-flock: open-source agents for Kubernetes" (1080x1920, burned-in captions) | logged as "Nichalia Schwartz", but see the TODO below | Draft as of 23 Nov; see Template B for its script. The channel's earlier Short is <https://www.youtube.com/shorts/YUvXYyZ0UxY> (reported by a teammate agent). |
| 1 Dec | **Who is allowed to write? Warble Cloud's vision and mission** (about 12 min, captions, chapters, 28 tags) | "Nichalia Schwartz" | Public: <https://youtu.be/ErUZutCdykQ> (published 1 Dec 2026, about 4:59 PM IST) |

`TODO(Avinash)`: voice attributions above are taken from the agents' notes. On 2 Dec the agent found that one voice ID it had been logging as Nichalia was actually another voice, and it concluded that the warble-flock Short (and the Reflexion trailer and Episode 1) had actually been rendered in a different, male voice than the one logged; please confirm per video before quoting a voice name publicly.

## LinkedIn

For the vision-and-mission video, the LinkedIn agent drafted the post, **showed the founder the exact text, and posted only after he approved it** (with the thumbnail attached and the YouTube link in the text). It went live on the Warble Cloud page on 1 Dec 2026 at 7:34 PM IST: <https://www.linkedin.com/feed/update/urn:li:share:7533531576123518976>

## ElevenLabs workflow, as we ran it

1. Write the script from verified facts (Template A).
2. Pick a voice from the ElevenLabs library; spell tricky names phonetically in the TTS text (for example, "Warble" was respelled so it is not heard as "Wobble"), then listen.
3. Render with TTS (`eleven_multilingual_v2` in our runs); check loudness, and re-record only the lines that came back quiet or wrong.
4. Assemble the video with `ffmpeg` (H.264 CRF 18, AAC 192k, faststart), add SRT/VTT captions, a thumbnail and a contact sheet.
5. Verify on-screen text and claims (we OCR'd frames for banned words in some runs).
6. Upload as Private or Unlisted first; make Public only on the owner's word.

## Guardrails that mattered

- **No publishing without the founder's own words.** The FRAKMA-X intro was re-voiced and then held as a draft when he said not to publish yet.
- **Voice rules:** an AI voice does not say "I'm Avinash Patil"; the intro was changed to speak as TechVox "from Avinash and the team".
- **Prompt injection:** YouTube Studio showed hidden text aimed at AI agents; the agent ignored it and said so.
- **Fact drift:** captions were re-checked against live endpoints (the 19-versus-5 tools catch in Case study 1).

## Music and sound

The plugin includes ElevenLabs music and sound-effects skills, and the first podcast episode shipped with short intro and outro stings. `TODO(Avinash)`: the logs we found do not say how those stings were generated, and we found no published video that records using ElevenLabs Music or Sound Effects output. Confirm before claiming either in the registration.

## Metrics

None are claimed here. Buffer reports impressions and views for the channels, but we have not verified those numbers for this repo. `TODO(Avinash)`: add real analytics if you want them.
