# Case study 2: promotion on YouTube and LinkedIn with the ElevenLabs plugin

## The setup

An ElevenLabs plugin was installed into Grok Bot on 9 Nov 2026. Its skills include text-to-speech, music, sound effects, speech-to-text and dubbing. One Grok Bot agent produced narrated videos; a second agent drafted and scheduled LinkedIn posts through Buffer. Videos went to our **TechVox By Warble Engineering** YouTube channel. The founder chose the voices, decided whether each video was public or unlisted, and approved the post wording.

## What was made (dates in IST)

| Date (2026) | Piece | Voice (ElevenLabs) | Status / link |
|---|---|---|---|
| 9 to 13 Nov | **Warble Origin Ep. 1: Agentic LLM Ops** (4:14 video from a podcast script, eight branded slides, intro and outro stings) | "Prashant Nair" | Public: <https://youtu.be/Flt2C1JhXq8> |
| 13 to 14 Nov | **Warble Cloud Investor Pitch** (about 3 min, from a nine-slide pitch) | "Neha P" | Unlisted (final cut): <https://youtu.be/A-oC45W04nw> |
| 16 Nov | Four campaign videos built from decks in our marketing repo, plus "How Warble Army Differs" | not recorded | Public: <https://youtu.be/87N92hm-5vo>, <https://youtu.be/qIu3l_oKyOA>, <https://youtu.be/DZiyw0AFsk0>, <https://youtu.be/7poB4A5MFBc>, <https://youtu.be/sYKA_dykV-4> |
| 16 to 21 Nov | **Ruffle MCP quickstart** (3:17 full and 1:16 short, from real `mcp.warbleoss.org` output) for the warbleoss.org demo slot | "Prashant Nair" | Draft as of 21 Nov; recut after the tool-count check in [Case study 1](01-warbleoss-reconciliation.md) |
| 23 Nov | Problem demo v2 (1:17) and journey video (2:31, narrator plus five clips of the founder's own recorded voice, no cloning) | "Ava" (ElevenLabs library voice) | Drafts as of 23 Nov |
| 23 Nov | 30-second vertical Short "Meet warble-flock: open-source agents for Kubernetes" (1080x1920, burned-in captions) | not confirmed | Draft as of 23 Nov; see [Template B](../../templates/youtube-shorts-elevenlabs/README.md) for its script. The channel's earlier Short: <https://www.youtube.com/shorts/YUvXYyZ0UxY> |
| 1 Dec | **Who is allowed to write? Warble Cloud's vision and mission** (about 12 min, captions, chapters, 28 tags) | "Nichalia Schwartz" | Public: <https://youtu.be/ErUZutCdykQ> (published 1 Dec 2026, about 4:59 PM IST) |

Voice names are as logged during production. Because one logged voice ID later turned out to belong to a different voice, we leave the voice for the 30-second Short unconfirmed. Template B asks you to check a voice ID in the ElevenLabs library before rendering.

## LinkedIn

For the vision-and-mission video, the LinkedIn agent drafted the post, **showed the founder the exact text, and posted only after he approved it** (with the thumbnail attached and the YouTube link in the text). It went live on the Warble Cloud page on 1 Dec 2026 at 7:34 PM IST: <https://www.linkedin.com/feed/update/urn:li:share:7533531576123518976>

## The ElevenLabs workflow we used

1. Write the script from verified facts ([Template A](../../templates/research-script-analyzer/README.md)).
2. Pick a voice from the ElevenLabs library. Spell tricky names phonetically in the text sent to text-to-speech (for example, "Warble" was respelled so it is not heard as "Wobble"), then listen.
3. Render the voiceover (we used `eleven_multilingual_v2`), check loudness, and re-record only the lines that came back quiet or wrong.
4. Assemble the video with `ffmpeg` (H.264 CRF 18, AAC 192k, faststart), and add SRT/VTT captions, a thumbnail and a contact sheet.
5. Check on-screen text and claims (in some runs we ran OCR on frames to catch words we wanted to avoid).
6. Upload as Private or Unlisted first, and make it Public only when the owner says so.

## Guardrails that mattered

- **Nothing published without the founder's approval.** The FRAKMA-X intro was re-voiced and then held as a draft when he said not to publish yet.
- **Voice rules.** An AI voice does not say "I'm Avinash Patil"; the intro was changed to speak as TechVox "from Avinash and the team".
- **Hidden instructions on web pages.** YouTube Studio showed hidden text aimed at AI agents; the agent ignored it and told the founder.
- **Facts that change.** Captions were re-checked against live endpoints (the 19-versus-5 tools catch in Case study 1).

## Music and sound

The plugin includes ElevenLabs music and sound-effects skills, and Episode 1 shipped with short intro and outro stings. We do not record how those stings were made, so we do not claim they came from ElevenLabs Music or Sound Effects.

## Metrics

We claim none. This repo does not include views, impressions or engagement numbers.
