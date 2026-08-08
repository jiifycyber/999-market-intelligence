const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers':
    'authorization, x-client-info, apikey, content-type',
};

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', {
      headers: corsHeaders,
    });
  }

  try {
    const body = await req.json();

    const task = body.task ?? 'general';
    const prompt = body.prompt ?? '';
    const context = body.context ?? {};

    if (!prompt || typeof prompt !== 'string') {
      return new Response(
        JSON.stringify({
          success: false,
          error: 'Prompt is required.',
        }),
        {
          status: 400,
          headers: {
            ...corsHeaders,
            'Content-Type': 'application/json',
          },
        },
      );
    }

    const apiKey = Deno.env.get('AI_API_KEY');

    if (!apiKey) {
      return new Response(
        JSON.stringify({
          success: false,
          error:
            'AI_API_KEY is not configured in Supabase Edge Function secrets.',
        }),
        {
          status: 500,
          headers: {
            ...corsHeaders,
            'Content-Type': 'application/json',
          },
        },
      );
    }

    const systemPrompt = `
You are the AI intelligence engine for 999 Market Intelligence.

Your role includes:

Lead intelligence
Prospect analysis
Sales strategy
Marketing strategy
SEO strategy
Campaign generation
Email generation
Follow-up generation
CRM intelligence
Business opportunity analysis
Conversion optimization
Customer acquisition strategy
Market research reasoning

Be specific and business-focused.

Task:
${task}

Additional context:
${JSON.stringify(context)}
`;

    const response = await fetch(
      'https://api.openai.com/v1/responses',
      {
        method: 'POST',
        headers: {
          'Authorization': `Bearer ${apiKey}`,
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          model: 'gpt-5',
          instructions: systemPrompt,
          input: prompt,
        }),
      },
    );

    const result = await response.json();

    if (!response.ok) {
      console.error(result);

      return new Response(
        JSON.stringify({
          success: false,
          error:
            result?.error?.message ??
            'AI provider request failed.',
        }),
        {
          status: response.status,
          headers: {
            ...corsHeaders,
            'Content-Type': 'application/json',
          },
        },
      );
    }

    let output = '';

    if (typeof result.output_text === 'string') {
      output = result.output_text;
    }

    if (!output && Array.isArray(result.output)) {
      for (const item of result.output) {
        if (!Array.isArray(item.content)) continue;

        for (const content of item.content) {
          if (
            content.type === 'output_text' &&
            typeof content.text === 'string'
          ) {
            output += content.text;
          }
        }
      }
    }

    return new Response(
      JSON.stringify({
        success: true,
        content: output,
        task,
      }),
      {
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json',
        },
      },
    );
  } catch (error) {
    console.error(error);

    return new Response(
      JSON.stringify({
        success: false,
        error:
          error instanceof Error
            ? error.message
            : String(error),
      }),
      {
        status: 500,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json',
        },
      },
    );
  }
});
