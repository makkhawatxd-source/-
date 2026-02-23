# Use Node.js 20 Alpine as base image (lightweight)
FROM node:20-alpine

# Set working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json (if available)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application code
COPY . .

# Expose Vite default port
EXPOSE 5173

# Start the application in development mode
CMD ["npm", "run", "dev", "--", "--host"]
