# Start from a lightweight Python base image
FROM python:3.9-slim

# Set working directory inside container
WORKDIR /app

# Copy app files
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Expose port 8000 to the host
EXPOSE 8000

# Run the Flask app
CMD ["python", "app.py"]
