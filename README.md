# Coding Assignment 11: Docker File

This project is to complete Coding Assignment 11, which requires setting up the dev environments using Docker Containers and submitting a Docker file. This README documents my step-by-step process, including creating project folders and required files.

## Workflow
The following is a step-by-step operation procedure.

### Step 1: Created project folder
Create and enter the root directory.
Open WSL2 and copy the following content.
```bash
mkdir coding_assignment11_huang_yirui
cd coding_assignment11_huang_yirui
```
### Step 2: Open VS Code and WSL2
Open the project folder in VS Code.
Copy the following content into WSL2 Terminal
```bash
code .
```

### Step 3: Initialize Git
Set up version control for the project.
Copy the following content into WSL2 Terminal
```bash
git init
```

### Step 4: Create React App with TypeScript
Run the code below into WSL2 Terminal; it will take some time, and when it finishes, it will display "Happy hacking!".
```bash
npx create-react-app yirui_huang_site --template typescript
```

### Step 5: Edit App.tsx
Open `yirui_huang_site/src/App.tsx` in VS Code.
Replace the contents of the file with the following content and save it.
```tsx
function App() {
  return (
    <div>
      <h1>Codin 1</h1>
    </div>
  );
}

export default App;
```

### Step 6: Create .gitignore
Create a file named `.gitignore` in the root directory.
This document helps prevent unnecessary files from being uploaded to GitHub.
Open the `.gitignore` file in VS Code, copy the following content into it, and save it.
```
node_modules
build
.env
```

### Step 7: Create Dockerfile
Create a file named `Dockerfile` in the root directory.
Open the `Dockerfile` file in VS Code, copy the following content into it, and save it.
```dockerfile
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
```

### Step 8: Create .dockerignore
Create a file named `.dockerignore` in the root directory.
This file prevents Docker from copying large files, thus reducing the image size.
Open the `.dockerignore` file in VS Code, copy the following content into it, and save it.
```
**/node_modules
**/npm-debug.log
build
```

### Step 9: Create docker-compose.dev.yml (dev environments)
Create a file named `docker-compose.dev.yml` in the root directory.
The `volumes` property maps to the `src` folder, enabling hot updates.
Open the `docker-compose.dev.yml` file in VS Code, copy the following content into it, and save it.
```yaml
version: "3.8"

services:
  app:
    container_name: huang_yirui_coding_assignment11
    build:
      context: .
    volumes:
      - ./huang_yirui_site/src:/app/src
    ports:
      - 7775:3000
    command: npm start
```
### Step 10: Running development containers
1. Ensure Docker Desktop is running.
2. In the WSL2 Terminal, run the following code in the project root directory.
```bash
docker compose -f docker-compose.dev.yml up
```
3. Open your browser and access:
`http://127.0.0.1:7775`
If the page displays `Codin 1`, it indicates success.

### Step 11: Stop the container:
In the WSL2 Terminal, run the following code in the project root directory.
```bash
docker compose -f docker-compose.dev.yml down
```

### Step 12: Create README.md
Create a file named `README.md` in the root directory.
This document contains information including the project purpose, each step of the operation process, the Dockerfile content, how to run development and production containers, and the Git commit steps.
Open the `README.md` file in VS Code, write and update all operations from start to finish.

### Step 13: Push to GitHub
1. Create a new repository on GitHub (do not initialize the README)
2. Add a remote repository:
```bash
git remote add origin https://github.com/Yirui-Huang227/coding_assignment11_huang_yirui.git
```
3. Add all files and commit
```bash
git add .
git commit -m "Initial commit"
```
4. Rename master to main:
```bash
git branch -m master main
```
5. Push to GitHub
```bash
git push -u origin main
```