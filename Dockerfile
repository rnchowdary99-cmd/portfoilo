# Use lightweight official Nginx image
FROM nginx:alpine

# Copy our portfolio page into Nginx's web folder
COPY index.html /usr/share/nginx/html/index.html

# Inform that the container serves HTTP on port 80
EXPOSE 80

# Start Nginx in the foreground so the container stays running
CMD ["nginx", "-g", "daemon off;"]
