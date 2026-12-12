FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl unzip \
      libfontconfig1 libx11-6 libxcursor1 libxinerama1 libxrandr1 libxi6 libgl1 libasound2 \
    && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL -o /tmp/godot.zip https://github.com/godotengine/godot-builds/releases/download/4.7.2-stable/Godot_v4.7.2-stable_linux.x86_64.zip \
    && unzip /tmp/godot.zip -d /opt && mv /opt/Godot_v4.7.2-stable_linux.x86_64 /usr/local/bin/godot && rm /tmp/godot.zip
WORKDIR /app
COPY project.godot relay.gd relay.tscn net_stub.gd ./
RUN godot --headless --path /app --import || true
# the hosting site sets PORT; relay.gd listens on it
CMD ["godot", "--headless", "--path", "/app"]
