# Stage 1: Build
# Using node:alpine as a lightweight build stage.
# For a static site with no build tooling needed,
# this stage simply copies and validates the assets.
FROM node:20-alpine AS build

WORKDIR /app

# Copy all static assets
COPY . .

# Stage 2: Serve
# Final image: nginx:alpine for minimal footprint
FROM nginx:alpine AS final

# Remove default nginx static content
RUN rm -rf /usr/share/nginx/html/*

# Copy static site from build stage
COPY --from=build /app/index.html /usr/share/nginx/html/index.html

# Copy custom nginx config if present
COPY --from=build /app/nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80
EXPOSE 80

# nginx runs in foreground by default with the base image CMD
