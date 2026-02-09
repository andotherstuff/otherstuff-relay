FROM denoland/deno:2.6.5

WORKDIR /app

# Cache dependencies by copying lockfile and config first
COPY deno.json deno.lock ./
RUN deno install

# Copy application source
COPY . .

EXPOSE 8000

CMD ["deno", "task", "start"]
