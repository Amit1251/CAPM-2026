# Initialize git metadata inside your local folder
git init

# Stage and commit your files
git add .
git commit -m "First commit"

# Rename your primary branch to 'main'
git branch -M main

# Link your local folder to your online GitHub repository URL
git remote add origin https://github.com

# Push and remember this destination for future updates
git push -u origin main


//-------------------------------------1. Daily Workflow (For Existing Repositories)----

# Step 1: Stage all file changes 
git add .

# Step 2: Save the changes locally with a descriptive note
git commit -m "Your commit message"

# Step 3: Upload the code to GitHub (e.g., 'main' or 'master' branch)
git push origin main
