# Generate natural Japanese dialogue with ElevenLabs

For JLPT listening, aim for quick replies, connected phrases, and softer ends to routine lines. Keep the words that distinguish the answers clear on the first listen. Use this guide with the [Japanese voice roster](voices.md) and the [media generation guide](CONTENT_MEDIA_GUIDELINES.md).

## Generate the dialogue

1. **Start with the approved spoken script.** Group words into phrases with ordinary Japanese punctuation. Use a short reply such as `はい。` when it suits the exchange. Reserve an ellipsis for a genuine hesitation. Keep speaker names and visual directions outside the speech input. [ElevenLabs prompting best practices](https://elevenlabs.io/docs/overview/capabilities/text-to-speech/best-practices#punctuation)
2. **Audition the voices on the actual lines.** Try Ryu and Kana for the Q68 dialogue and Kyon for the narrator. These are starting picks from our roster. A voice's recorded delivery influences its generated pace and articulation, so compare the same line across voices before adjusting the prompt. [ElevenLabs guidance on pace and voice selection](https://elevenlabs.io/docs/overview/capabilities/text-to-speech/best-practices#pace)
3. **Generate both dialogue turns together.** Use Text to Dialogue with `eleven_v4`, the model ElevenLabs recommends for this endpoint. Generate the narrator independently so you can keep the question delivery and the pauses around the dialogue consistent across takes. [ElevenLabs Text to Dialogue](https://elevenlabs.io/docs/overview/capabilities/text-to-dialogue)
4. **Direct delivery one turn at a time.** Generate a take with plain text first. For a second take, add a short cue in square brackets to the reply, such as `[quick, casual reply]`. Tags are free-text directions, and their effect varies by voice and take. Eleven v3 and v4 use tags, punctuation, and phrasing for pacing. They do not use the numeric Speed control or SSML break tags. [ElevenLabs audio tags](https://elevenlabs.io/docs/help-center/product/core-capabilities/text-to-speech/how-do-audio-tags-work-with-eleven-v3-and-v4) · [ElevenLabs voice controls](https://elevenlabs.io/docs/eleven-agents/customization/voice/best-practices/conversational-voice-design)

Use this request body with `POST /v1/text-to-dialogue` for the tagged Q68 take. The tag belongs to Kana's reply. [Create dialogue API](https://elevenlabs.io/docs/api-reference/text-to-dialogue/convert)

```json
{
  "model_id": "eleven_v4",
  "language_code": "ja",
  "inputs": [
    {
      "voice_id": "8zFFBbtAT2eoznLuzUMT",
      "text": "この黄色い紙を、はさみで切ってください。"
    },
    {
      "voice_id": "dhGvgIx0X6G3xzSWqOye",
      "text": "[quick, casual reply] はい。"
    }
  ]
}
```

## Compare with the existing Multilingual v2 workflow

- Compare the Q68 pilot's `0.85` speed with `1.0` using the same text, voices, and assembly. If the dialogue still feels slow, try `1.05` and then `1.10`. These are trial values for this project. ElevenLabs documents a supported range of `0.7` to `1.2` for models with a speed control and warns that extremes can affect audio quality. [ElevenLabs guidance on pace](https://elevenlabs.io/docs/overview/capabilities/text-to-speech/best-practices#pace)
- If separately generated turns leave an awkward gap, shorten the silence between them before increasing the speech rate. Preserve the longer pauses between the narrator and the dialogue. For a pause *inside* a Multilingual v2 turn, use a break tag such as `<break time="0.3s" />` only where needed. [ElevenLabs guidance on pauses](https://elevenlabs.io/docs/help-center/product/core-capabilities/text-to-speech/how-can-i-add-pauses)

## Review the takes

1. Compare the complete takes at similar volume and normal playback speed on a phone. Listen for a quick but believable exchange, with less weight on the short reply.
2. Ask a reviewer to answer with the audio and choices on the first listen, with the transcript hidden. For Q68, check that both `黄色い` and `紙` are audible. One distinguishes the color and the other distinguishes the object.
3. If a cue is hard to hear, regenerate that line with a clearer delivery or choose a clearer voice. Use relaxed articulation on routine phrases. Keep music, masking noise, and deliberate muffling out of the scored track.
4. Record the selected model, voice IDs, synthesis text, tags, speed where supported, and any edited pauses in the asset manifest.
