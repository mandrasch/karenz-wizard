// Static build-time endpoint for https://karenz-wizard.at/llms.txt
// (llms.txt convention: https://llmstxt.org).
import type { APIRoute } from 'astro';
import { buildLlmsTxt } from '~/llms';

export const prerender = true;

export const GET: APIRoute = () =>
  new Response(buildLlmsTxt(), {
    headers: {
      'Content-Type': 'text/markdown; charset=utf-8',
    },
  });
