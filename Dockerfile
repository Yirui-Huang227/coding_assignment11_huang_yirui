# Development environment
FROM node:14-alpine
ENV NODE_ENV=development
WORKDIR /huang_yirui_site

# Copy package.json and package-lock.json
COPY huang_yirui_site/package*.json ./

# install npm
RUN npm install

# Copy Project File
COPY huang_yirui_site/ .

# Expose port
EXPOSE 3000

# Start the app
CMD ["npm", "start"]