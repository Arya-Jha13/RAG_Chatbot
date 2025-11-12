# Use official Python image
FROM python:3.10-slim

# Prevent Python from writing .pyc files & using output buffering
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set working directory
WORKDIR /app

# Copy only dependency file first (for caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy rest of the project
COPY . .

# Expose Streamlit’s default port
EXPOSE 8501

# Default command to run Streamlit app
CMD ["streamlit", "run", "main.py"]
