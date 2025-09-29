# Use official Python image
FROM python:3.11-slim

WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy source code and .env file
COPY . .
COPY .env .env

# Expose port if needed (optional, for webhook mode)
# EXPOSE 8080

# Run the bot
CMD ["python", "main.py"]
