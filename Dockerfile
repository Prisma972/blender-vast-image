# Extension de l'image officielle Vast: conserve son accès SSH et son démarrage GPU.
FROM vastai/base-image:cuda-12.4.1-auto

USER root
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update -qq && apt-get install -y --no-install-recommends \
    ca-certificates curl xz-utils ffmpeg python3 \
    libegl1 libgl1 libopengl0 libxi6 libxxf86vm1 libxfixes3 libxrender1 \
    libxkbcommon0 libsm6 libgomp1 libvulkan1 libglvnd0 libx11-6 \
    && rm -rf /var/lib/apt/lists/*

ARG BLENDER_VERSION=5.3.0
RUN set -eux; \
    curl -fL --retry 6 --retry-connrefused --retry-delay 5 \
      "https://download.blender.org/release/Blender5.3/blender-${BLENDER_VERSION}-linux-x64.tar.xz" \
      -o /tmp/blender.tar.xz; \
    curl -fL --retry 6 --retry-connrefused --retry-delay 5 \
      "https://download.blender.org/release/Blender5.3/blender-${BLENDER_VERSION}.sha256" \
      -o /tmp/blender.sha256; \
    expected="$(grep "blender-${BLENDER_VERSION}-linux-x64.tar.xz" /tmp/blender.sha256 | awk '{print $1}')"; \
    test -n "$expected"; echo "$expected  /tmp/blender.tar.xz" | sha256sum -c -; \
    mkdir -p /opt/blender; \
    tar -xf /tmp/blender.tar.xz -C /opt/blender --strip-components=1; \
    rm -f /tmp/blender.tar.xz /tmp/blender.sha256; \
    test -x /opt/blender/blender; /opt/blender/blender --version | grep -q 'Blender 5.3'; \
    ffmpeg -version >/dev/null

WORKDIR /workspace
