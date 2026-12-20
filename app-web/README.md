# Web app

React 18 + Vite + TypeScript + Tailwind CSS customer front end for Good Food. Part of the [Good Food platform](../README.md).

Pages: home, menu, cart, account, sign-in, password reset and table reservation. The interface is in French, the language of the target market.

```bash
npm ci
npm run dev      # http://localhost:5173
npm run build    # static files in dist/
npm run lint
```

The production image serves `dist/` with nginx (see `Dockerfile` and `nginx.conf`).

> **Status:** the pages are UI mock-ups with static content. They are not connected to the microservices yet.
