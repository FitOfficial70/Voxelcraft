export default {
  async fetch(request, env) {
    const url = new URL(request.url);

    if (url.pathname === '/api/health' && request.method === 'GET') {
      return Response.json({
        ok: true,
        service: 'voxelcraft',
        runtime: 'cloudflare-workers',
        bindings: {
          d1: Boolean(env.VOXELCRAFT_DB),
          kv: Boolean(env.VOXELCRAFT_CACHE),
          r2: Boolean(env.VOXELCRAFT_ASSETS),
        },
      });
    }

    if (!env.ASSETS) {
      return new Response('Cloudflare static assets binding is not configured.', { status: 500 });
    }

    return env.ASSETS.fetch(request);
  },
};
