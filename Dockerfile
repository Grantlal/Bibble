# Use an official Python runtime as a parent image
# Use a more recent Debian-based Python image
FROM python:3.9-slim-bullseye

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    libgl1-mesa-glx \
    libglib2.0-0 \
    v4l-utils \
    libusb-1.0-0

# Rest of the Dockerfile remains the same
WORKDIR /app

# Copy the requirements file first to leverage Docker cache
COPY requirements.txt ./

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Set environment variables
ENV PYTHONUNBUFFERED=1

# Expose any necessary ports (if you're adding a web interface)
EXPOSE 8080

# Run the script
CMD ["python", "bibble.py"]
