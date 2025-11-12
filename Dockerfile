# Start from latest Alpine base image
FROM alpine:latest

# Install git, gawk (full awk), and grep
RUN apk add --no-cache git gawk grep

# Set default working directory
WORKDIR /app

# Verify installations
RUN git --version && awk --version && grep --version

# Default command: interactive shell
CMD ["sh"]
