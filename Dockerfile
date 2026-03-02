# Use lightweight Python image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy app file
COPY app.py .

# Create data directory inside container
RUN mkdir -p /data

# Declare volume (for persistence)
VOLUME ["/data"]

# Run the script
CMD ["python", "app.py"]