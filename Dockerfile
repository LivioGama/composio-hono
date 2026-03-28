FROM oven/bun:1 AS base
WORKDIR /app

# Install dependencies
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --production

# Copy source
COPY server.ts ./

# Expose port
ENV PORT=8000
EXPOSE 8000

CMD ["bun", "run", "server.ts"]
