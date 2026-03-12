FROM ghcr.io/astral-sh/uv:debian

ENV UV_TOOL_DIR=/opt/uv-tools
ENV UV_TOOL_BIN_DIR=/opt/uv-tools/bin
ENV HF_HOME=/opt/hf-cache
ENV PATH=/opt/uv-tools/bin:${PATH}

# Install pocket-tts into /opt so it remains accessible when the container runs as a non-root UID/GID.
RUN uv tool install pocket-tts

# Keep model cache outside /root to avoid permission issues when running with --user.
RUN mkdir -p /opt/hf-cache

# Warm up once during build so required HF assets are baked into the image and runtime skips downloads.
# Cycle through all the available voices here.
RUN pocket-tts generate --output-path /tmp/warmup.wav --voice alba --text "warmup"
RUN pocket-tts generate --output-path /tmp/warmup.wav --voice azelma --text "warmup"
RUN pocket-tts generate --output-path /tmp/warmup.wav --voice cosette --text "warmup"
RUN pocket-tts generate --output-path /tmp/warmup.wav --voice eponine --text "warmup"
RUN pocket-tts generate --output-path /tmp/warmup.wav --voice fantine --text "warmup"
RUN pocket-tts generate --output-path /tmp/warmup.wav --voice javert --text "warmup"
RUN pocket-tts generate --output-path /tmp/warmup.wav --voice jean --text "warmup"
RUN pocket-tts generate --output-path /tmp/warmup.wav --voice marius --text "warmup"

# Remove warmup output after cache priming.
RUN rm -f /tmp/warmup.wav

# Make installed tools readable for arbitrary runtime users.
RUN chmod -R a+rX /opt/uv-tools

# Keep HF cache writable so --voice can download additional assets and create lock files.
RUN chmod -R a+rwX /opt/hf-cache

ENTRYPOINT ["pocket-tts"]
