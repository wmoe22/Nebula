/// Reusable guidance for the skill keys in questionbank/ged_original/skills.json.
typedef GedStrategy = ({String method, String tip});

const gedStrategies = <String, GedStrategy>{
  'unit-rates': (
    method:
        'Find the unit after “per” and divide by the number of those units. For example, divide labels by minutes to get labels per minute. Compare rates in matching units.',
    tip:
        'Multiply the unit rate by the number of units. You should recover the original total.',
  ),
  'percent-change': (
    method:
        'Find the starting value and the new value. Subtract the start from the new value. Divide the change by the starting value and multiply by 100.',
    tip:
        'A drop from 50 to 40 is 10 out of the original 50, so the decrease is 20%.',
  ),
  'number-operations': (
    method:
        'Put values in matching units. To compare fractions and decimals, write them all as decimals and line up the decimal points. For calculations, estimate first and check the sign.',
    tip:
        'On a number line, the value farther left is smaller. For distance from a target, compare the absolute differences.',
  ),
  'algebraic-expressions': (
    method:
        'Identify what each variable represents. Write the operations in order, using parentheses for groups. Substitute known values or combine like terms as needed.',
    tip:
        'Put a negative value in parentheses when substituting it into a power.',
  ),
  'linear-equations': (
    method:
        'Write an equation with the unknown on one side if possible. Undo addition or subtraction, then undo multiplication or division. Apply each operation to both sides.',
    tip:
        'Substitute your result into the original equation. Both sides should have the same value.',
  ),
  'graphs-and-functions': (
    method:
        'Read the axes and scales. Find the input, trace to the graph, then read the output. For a rate, divide the change in output by the change in input.',
    tip: 'The output when the input is zero tells you the starting value.',
  ),
  'geometry-measurement': (
    method:
        'Decide whether you need a length, area or volume. Label the relevant dimensions in matching units, then choose the formula. Split complex shapes into familiar pieces.',
    tip: 'Check the units. Area uses square units and volume uses cubic units.',
  ),
  'data-and-probability': (
    method:
        'Identify the group you are measuring. For probability, count favorable outcomes and divide by all equally likely outcomes in that group. For a summary statistic, list the relevant values first.',
    tip: 'Words like “among” narrow the group that belongs in the denominator.',
  ),
  'reading-evidence': (
    method:
        'Restate the question in your own words. Find the sentence that best supports your answer and read the lines around it. Check every part of the choice against that evidence.',
    tip:
        'A choice can repeat words from the passage and still change their meaning.',
  ),
  'compare-arguments': (
    method:
        'Write each author’s main claim in a few words. Match each claim to its strongest evidence. Check which evidence directly addresses the point in dispute.',
    tip: 'Ask whether the evidence measures the outcome the author promises.',
  ),
  'grammar-and-usage': (
    method:
        'Read the whole sentence. Identify its subject and verb, then check what changes across the choices. Read the selected version in context for agreement, tense and punctuation.',
    tip:
        'Temporarily remove phrases between the subject and verb to hear whether they agree.',
  ),
  'editing-and-revision': (
    method:
        'Identify the purpose of the paragraph. Read the sentences before and after the proposed edit. Choose the wording that makes the connection clear and preserves the intended meaning.',
    tip:
        'For a transition, decide first whether the next sentence adds detail, contrasts or gives a result.',
  ),
  'extended-response': (
    method:
        'Compare the claims and evidence in both texts. State which argument is better supported. Use specific details from each text and explain how they support your judgment.',
    tip:
        'After each quotation, explain why that evidence is relevant or reliable.',
  ),
  'experimental-design': (
    method:
        'Identify what researchers changed, what they measured and what they kept constant. Compare the groups and look for other differences that could affect the outcome.',
    tip:
        'If two factors change together, the experiment may leave their effects tangled.',
  ),
  'interpret-data': (
    method:
        'Read the title, labels and units. Locate the exact groups and dates in the question. Compare their values using the requested difference, ratio or trend.',
    tip:
        'Check the scale and whether the values are counts, percentages or rates.',
  ),
  'scientific-evidence': (
    method:
        'Turn the claim into a prediction. Find the observation that would support or weaken it, then compare that prediction with the actual results.',
    tip: 'An observed association alone cannot establish cause and effect.',
  ),
  'quantitative-reasoning': (
    method:
        'Write the unit your answer needs. List the measurements with their units, convert them to a common scale and arrange the calculation so unwanted units cancel.',
    tip: 'Estimate first and keep extra digits until the final rounding step.',
  ),
  'source-analysis': (
    method:
        'Identify the speaker, audience and purpose. Locate the words that express the speaker’s position. Separate what the source says from what you infer.',
    tip:
        'Check whether the speaker is describing a current condition or proposing a change.',
  ),
  'historical-arguments': (
    method:
        'Place the events in time. Identify the claim about what changed or why. Look for evidence connecting the events and check for competing explanations.',
    tip:
        'An earlier event needs a clear link to the later outcome to support a causal claim.',
  ),
  'civic-evidence': (
    method:
        'Identify the decision and who has authority to make it. Find the relevant rule in the source. Match the actor, action and limits in each option to that rule.',
    tip:
        'Distinguish the power to propose a change from the power to approve it.',
  ),
};

String gedTopicLabel(String topic) => gedStrategies.containsKey(topic)
    ? topic[0].toUpperCase() + topic.substring(1).replaceAll('-', ' ')
    : topic;
