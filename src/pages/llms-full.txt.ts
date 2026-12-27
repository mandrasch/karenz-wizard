// Static build-time endpoint for https://karenz-wizard.at/llms-full.txt
// (llms.txt convention: https://llmstxt.org).
import type { APIRoute } from 'astro';
import { buildLlmsFullTxt } from '~/llms';

export const prerender = true;

export const GET: APIRoute = () =>
  new Response(buildLlmsFullTxt(), {
    headers: {
      'Content-Type': 'text/markdown; charset=utf-8',
    },
  });
