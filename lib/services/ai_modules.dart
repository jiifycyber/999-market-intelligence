import 'market_ai_service.dart';
import '../models/ai_result.dart';

class AiModules {
  static final MarketAiService ai = MarketAiService();

  static Future<AiResult> leadScoring({required String leadData}) {
    return ai.run(
      task: 'lead_scoring',
      prompt:
          '''
Score this lead from 0 to 100.

$leadData

Explain:
- score
- buying intent
- urgency
- estimated value
- next action
''',
    );
  }

  static Future<AiResult> followUp({required String leadData}) {
    return ai.run(
      task: 'follow_up',
      prompt:
          '''
Create the best follow-up message for this lead:

$leadData

Return:
- SMS version
- email version
- call opener
''',
    );
  }

  static Future<AiResult> adCopy({required String offer}) {
    return ai.run(
      task: 'advertising',
      prompt:
          '''
Create advertising copy for:

$offer

Return versions for:
Google Ads
Facebook
Instagram
Landing page headline
CTA
''',
    );
  }

  static Future<AiResult> businessAdvisor({required String question}) {
    return ai.run(task: 'business_advisor', prompt: question);
  }

  static Future<AiResult> pipelineAnalysis({required String pipeline}) {
    return ai.run(
      task: 'pipeline_analysis',
      prompt:
          '''
Analyze this sales pipeline:

$pipeline

Identify:
- hottest opportunities
- stalled opportunities
- likely conversions
- follow-ups needed
- revenue opportunities
''',
    );
  }

  static Future<AiResult> marketOpportunity({required String market}) {
    return ai.run(
      task: 'market_opportunity',
      prompt:
          '''
Analyze this market:

$market

Identify:
- opportunities
- customer segments
- acquisition channels
- competition considerations
- marketing angles
- sales strategy
''',
    );
  }
}
