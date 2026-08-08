import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/ai_result.dart';

class MarketAiService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<AiResult> run({
    required String task,
    required String prompt,
    Map<String, dynamic>? context,
  }) async {
    try {
      final response = await _supabase.functions.invoke(
        'market-ai',
        body: {'task': task, 'prompt': prompt, 'context': context ?? {}},
      );

      final data = response.data;

      if (data is Map<String, dynamic>) {
        return AiResult.fromJson(data);
      }

      if (data is Map) {
        return AiResult.fromJson(Map<String, dynamic>.from(data));
      }

      return const AiResult(
        success: false,
        content: '',
        error: 'Unexpected AI response.',
      );
    } catch (e) {
      return AiResult(success: false, content: '', error: e.toString());
    }
  }

  Future<AiResult> analyzeLead({
    required String name,
    required String company,
    required String notes,
  }) {
    return run(
      task: 'lead_analysis',
      prompt:
          '''
Analyze this sales lead.

Name: $name
Company: $company
Notes: $notes

Return:
1. Lead quality
2. Priority
3. Buying intent
4. Recommended next action
5. Suggested outreach
6. Risk factors
''',
    );
  }

  Future<AiResult> writeEmail({
    required String prospect,
    required String business,
    required String goal,
  }) {
    return run(
      task: 'email_writer',
      prompt:
          '''
Write a professional sales email.

Prospect: $prospect
Business: $business
Goal: $goal

Keep it concise, personalized, and action-oriented.
''',
    );
  }

  Future<AiResult> createCampaign({
    required String business,
    required String offer,
    required String audience,
  }) {
    return run(
      task: 'campaign_generator',
      prompt:
          '''
Create a marketing campaign.

Business: $business
Offer: $offer
Target audience: $audience

Include:
- campaign angle
- headline
- ad copy
- CTA
- audience strategy
- follow-up sequence
''',
    );
  }

  Future<AiResult> seoAudit({
    required String website,
    required String industry,
  }) {
    return run(
      task: 'seo_analysis',
      prompt:
          '''
Create an SEO improvement plan.

Website: $website
Industry: $industry

Analyze:
- search intent
- keywords
- local SEO
- content opportunities
- technical SEO priorities
- conversion opportunities
''',
    );
  }

  Future<AiResult> prospectResearch({
    required String company,
    required String industry,
    required String location,
  }) {
    return run(
      task: 'prospect_research',
      prompt:
          '''
Create a sales prospect intelligence report.

Company: $company
Industry: $industry
Location: $location

Return:
- ideal customer profile fit
- likely needs
- pain points
- opportunity score
- recommended pitch
- next action
''',
    );
  }

  Future<AiResult> salesStrategy(String situation) {
    return run(
      task: 'sales_strategy',
      prompt:
          '''
Act as a sales intelligence strategist.

Situation:
$situation

Determine the best next actions, messaging, priorities,
follow-up sequence, and conversion strategy.
''',
    );
  }
}
