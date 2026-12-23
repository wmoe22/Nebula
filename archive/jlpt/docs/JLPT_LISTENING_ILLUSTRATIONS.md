# Create JLPT N5 listening illustrations

## Check the official item format

The JLPT's public N5 guidance describes what each item tests. Task-based comprehension asks learners to identify what to do. Key-point comprehension asks them to pick out the requested information. In verbal expressions, learners use an illustration and the spoken situation to choose what to say. Quick response tests the reply to a short utterance. [Official N5 item purposes](https://www.jlpt.jp/e/guideline/pdf/n5_e_revised.pdf#page=1)

In the 2012 official N5 workbook, the illustrated choices and scenes use black and gray line art with light shading on white. Some task-based items have printed choices. Verbal-expression scenes use a dark arrow to mark the person. The key-point section uses printed color words for the item about pens and pencils, on printed page 41. I found no universal black-and-white requirement in the public JLPT materials I checked. Use the workbook as a reference for format and create original art for our items. [Official workbook index and terms](https://www.jlpt.jp/e/samples/sampleindex.html) · [Illustrated choices](https://jlptsensei.com/wp-content/uploads/2017/10/JLPT-N5-practice-test-listening-section.pdf#page=4) · [Printed color choices](https://jlptsensei.com/wp-content/uploads/2017/10/JLPT-N5-practice-test-listening-section.pdf#page=11)

## Choose the visual before generating

- **Task-based or key-point comprehension.** Use a picture when the learner needs to inspect a scene or compare visible choices. Use printed choices when words carry the distinction, as with colors. Keep alternative panels the same size and use the same viewpoint and line weight.
- **Verbal expressions.** Draw one scene with the gesture and setting the learner needs to interpret. Add the arrow in the layout after generating the artwork so it points to exactly one person. Keep the spoken response choices out of the scene.
- **Quick response.** Use audio for the stimulus and the spoken choices. Skip the illustration.

Start with black outlines, a white background, and light gray fills where they clarify shapes. Crop around the evidence. Use a restrained layout with no decorative objects. If hue is an answer cue, use printed color words for a monochrome mock. A color-dependent picture needs the tested hues, and the item needs an equivalent way to convey that distinction when the colors cannot be perceived. [Media generation guide](CONTENT_MEDIA_GUIDELINES.md)

## Generate and check the artwork

1. **Write down the exact visual facts.** Include the people, actions, object counts, positions, or other details that affect the answer. Specify which details can vary and where the app places any numbers or arrows.
2. **Choose the rendering method.** Draw exact objects, clocks, signs, maps, labels, and arrows with vector art or code. Use GPT Image for scenes where body language or context matters. If you are selecting an explicit OpenAI API model for a reproducible run, use `gpt-image-2.6-sunburst` and record the model ID and prompt. [OpenAI model reference](https://developers.openai.com/api/docs/models/gpt-image-2.6-sunburst) · [OpenAI image prompting guide](https://developers.openai.com/api/docs/guides/image-prompting)
3. **Prompt for an original exam-style scene.** Describe the action and the few props that establish it. Specify the framing, perspective, line art, and background. Keep lettering, arrows, and numbers out of the generated artwork so the layout can position them precisely.
4. **Review the export at phone size.** Check every answer-critical fact against the script. For monochrome art, verify that the choices stay distinct in grayscale. Ask a reviewer to answer using only the final audio and learner-facing visuals before showing the key.

### Example image prompt

> Draw one original illustration for an N5 listening question. A customer stands at a bakery counter and points at a round loaf in a display case. A clerk stands behind the counter facing the customer. Frame both people, the pointing hand, and the loaf at eye level in a landscape panel. Use clean black outlines, light gray shading, and a plain white background. Leave space above the customer for an arrow that will be added later. Exclude lettering, speech bubbles, logos, and arrows.

## Apply the rule to Set 46 Q68

The dialogue identifies a sheet of yellow paper. The current admin image uses color because blue paper and yellow paper have the same shape, and white string and yellow string have the same shape. For a monochrome mock, use the four existing printed Japanese choices in order. The spoken script can stay the same. [Current image and production record](../questionbank/media/gen-n5-t46-068/v1/manifest.json)
