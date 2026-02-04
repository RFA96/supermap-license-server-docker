FROM ubuntu:22.04

LABEL maintainer="SuperMap Indonesia Representative Team"

# Install required dependencies
# libc6 & libx11-6 are essential for Java/OpenJRE
RUN apt-get update && apt-get install -y \
    procps \
    net-tools \
    iputils-ping \
    curl \
    libc6 \
    libx11-6 \
    && rm -rf /var/lib/apt/lists/*

# Set initial working directory for extraction
WORKDIR /opt/supermap

# Copy the tarball file
COPY supermap-bslicense-server-3.1.6-linux-x64.tar.gz .

# Extract with --strip-components=1 to flatten the folder structure
# Result: 'bin', 'lib', etc. folders will be directly in /opt/supermap
RUN tar -zxf supermap-bslicense-server-3.1.6-linux-x64.tar.gz --strip-components=1 \
    && rm supermap-bslicense-server-3.1.6-linux-x64.tar.gz

# Remove 'sudo' command from startup script since container runs as root
RUN sed -i 's/sudo //g' bin/startup.sh

# Grant execute permissions
RUN chmod +x bin/startup.sh bin/shutdown.sh

# IMPORTANT: Change working directory to bin folder
# This mimics the manual "cd bin" step so script paths resolve correctly
WORKDIR /opt/supermap/bin

EXPOSE 9183

# Run startup.sh from within the bin folder
# tail -f /dev/null keeps the container alive after the script completes
ENTRYPOINT ["/bin/bash", "-c", "./startup.sh && echo 'License Server started in background...' && tail -f /dev/null"]
