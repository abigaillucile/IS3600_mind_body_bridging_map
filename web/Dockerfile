# ---- Build stage: compile Flutter web ----
    FROM ghcr.io/cirruslabs/flutter:stable AS build
    WORKDIR /app
    
    # Copy source
    COPY . .
    
    # Enable web, fetch deps, and build release
    RUN flutter config --enable-web
    RUN flutter pub get
    # You can drop --web-renderer if you prefer auto; canvaskit is fastest for most apps
    RUN flutter build web --release --web-renderer canvaskit --pwa-strategy=none
    
    # ---- Run stage: serve with nginx on $PORT (8080) ----
    FROM nginx:alpine
    # Copy compiled web assets
    COPY --from=build /app/build/web /usr/share/nginx/html
    
    # Replace default site with SPA-friendly config that listens on 8080
    COPY nginx.conf /etc/nginx/conf.d/default.conf
    
    EXPOSE 8080
    CMD ["nginx", "-g", "daemon off;"]
    