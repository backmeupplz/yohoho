FROM oven/bun:1.4.5-slim@sha256:b780593f3e10918cbdaec3d5a08d52224b9198069a65eb47812085c2ec007643
# Bun images are never re-pushed, so pick up Debian security fixes here (zlib1g CVE-2026-85091, libzstd1 CVE-2026-124851).
# This layer is cached: a later fix needs a no_cache deploy, a base bump or an edit to this line.
RUN apt-get update && apt-get install -y --no-install-recommends --only-upgrade zlib1g libzstd1 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY package.json bun.lock ./
RUN --mount=type=cache,target=/root/.bun/install/cache bun install --frozen-lockfile --production --omit=peer --backend=copyfile
COPY . .
ENV NODE_ENV=production
CMD ["bun", "app.ts"]
