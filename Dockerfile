# Use a small base image
FROM node:18-alpine AS base
WORKDIR /app

# Install deps separately for caching
COPY package.json package-lock.json* ./
RUN npm ci --omit=dev

# Copy app source
COPY . .

# Run as non-root (alpine node image includes user 'node')
USER node
EXPOSE 3000
ENV NODE_ENV=production
CMD ["npm", "start"]
# Above command will start the application in production mode

#  Human readable format of the Dockerfile -> we are using multi-stage builds to create a small production image.
#  The base image is node:18-alpine, which is a lightweight Node.js image based on Alpine Linux. 
#  We set the working directory to /app and copy the package.json and package-lock.json files to install dependencies. 
#  We use npm ci --omit=dev to install only production dependencies. 
#  Then we copy the rest of the application code and switch to a non-root user for security. 
#  Finally, we expose port 3000 and set the command to start the application in production mode.
