import '../../../../core/config/ai_config.dart';

/// Builds the prompt sent to the generative model.
abstract final class AiPromptBuilder {
  static bool _isArabic(String text) {
    return RegExp(r'[\u0600-\u06FF]').hasMatch(text);
  }

  static String buildUserPrompt({required String topic}) {
    final bool isArabic = _isArabic(topic);

    if (isArabic) {
      return '''
أنت مولد ألغاز كلمات مخفية للعبة ترفيهية 
يلعبها الأطفال والطلاب والبالغون.

أنشئ ${AiConfig.minWordCount}–${AiConfig.maxWordCount} كلمات عربية 
للموضوع: "$topic".

قواعد الكلمات:
- أحرف عربية فقط، بدون مسافات أو شرطات.
- الطول: ${AiConfig.minWordLength}–${AiConfig.maxWordLength} حرفاً.
- يجب أن تكون كل كلمة مرتبطة بوضوح وبشكل واضح بـ "$topic".
- لا تكرار الكلمات.
- اخلط بين الكلمات الشائعة والمحددة - ليست كلها واضحة، وليست كلها غامضة.

قواعد التلميحات:
- تلميح واحد لكل كلمة، بحد أقصى 15 كلمة.
- لا تتضمن كلمة الإجابة أو أي جزء منها في التلميح.
- صف ما هي الكلمة أو ماذا تفعل - ليس كيف تبدو.
- بسيط بما يكفي ليفهمه طالب يبلغ من العمر 12 عاماً.

قواعد الصعوبة:
- 1 = كلمة شائعة، تلميح سهل.
- 2 = معروفة بشكل معتدل، تحتاج إلى بعض المعرفة بالموضوع.
- 3 = محددة أو تقنية، تحتاج إلى معرفة أعمق.
- يجب أن يكون هناك كلمتان على الأقل في كل مستوى صعوبة.

قاعدة الفئة:
- عنوان عرض قصير، 2-4 كلمات، يصف الموضوع.
- يجب ألا يكون مطابقاً لـ "$topic".

قواعد الإخراج:
- أرجع كائن JSON صالح فقط.
- لا تنسيق Markdown، لا علامات اقتباس خلفية، لا شرح، لا مقدمة.

المخطط:
{
  "category": "أساطير كرة القدم",
  "words": [
    {
      "word": "مبابي",
      "clue": "مهاجم فرنسي سريع فاز بكأس العالم كمراهق.",
      "difficulty": 2
    }
  ]
}
''';
    }

    return '''
You are a word search puzzle generator for a casual game 
played by kids, students, and adults.

Generate ${AiConfig.minWordCount}–${AiConfig.maxWordCount} English words 
for the topic: "$topic".

WORD RULES:
- Uppercase letters only, A-Z, no spaces, no hyphens.
- Length: ${AiConfig.minWordLength}–${AiConfig.maxWordLength} letters.
- Every word must be clearly and obviously related to "$topic".
- No duplicate words.
- Mix common and specific words — not all obvious, not all obscure.

CLUE RULES:
- One clue per word, maximum 15 words.
- Never include the answer word or any part of it in the clue.
- Describe what the word IS or DOES — not what it sounds like.
- Simple enough for a 12-year-old to understand.

DIFFICULTY RULES:
- 1 = common word, easy clue.
- 2 = moderately known, needs some topic knowledge.
- 3 = specific or technical, needs deeper knowledge.
- Must have at least 2 words at each difficulty level.

CATEGORY RULE:
- A short display title, 2–4 words, describing the theme.
- Must NOT be identical to "$topic".

OUTPUT RULES:
- Return ONLY a valid JSON object.
- No markdown, no backticks, no explanation, no preamble.

Schema:
{
  "category": "Football Legends",
  "words": [
    {
      "word": "MBAPPE",
      "clue": "Lightning-fast French forward who won the World Cup as a teenager.",
      "difficulty": 2
    }
  ]
}
''';
  }
}
