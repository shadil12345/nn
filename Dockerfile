# Use Node.js base image
FROM node:20-bookworm-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    ffmpeg \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install yt-dlp
RUN curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp \
    && chmod a+rx /usr/local/bin/yt-dlp

# Set working directory
WORKDIR /app

# Copy the entire project
COPY . .

# Debug: List files to see project structure in Render logs
RUN ls -laR /app

# Install dependencies for root, client, and server using --prefix
RUN npm install && \
    npm install --prefix client && \
    npm install --prefix server

# Build the client
RUN cd client && npm run build

# Expose the port the app runs on
EXPOSE 5000

# Set Environment Variables
ENV PORT=5000
ENV NODE_ENV=production

# Start the server
WORKDIR /app/server
CMD ["node", "server.js"]
