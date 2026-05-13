# Base image
FROM node:20.17.0-alpine

# working directory
WORKDIR /app

# Copy dependencies in working directory
COPY package*.json /app

# install dependencies into working directory
RUN npm install

# Copy other files into the working directory
COPY . .

# Expose port
EXPOSE 3000

# command to start the application
CMD ["node", "index.js"]