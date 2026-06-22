# Study Base

STUDY BASE — NCERT solutions, chapter answers, notes, and PDFs for Classes 6–12.

This is a static site built with HTML, CSS and JavaScript.

Local preview:

```bash
# open index.html in your browser or use a simple HTTP server
# Python 3
cd "C:\Users\Shree\Documents\StudyBase"
python -m http.server 8000
# Then open http://localhost:8000
```

Publishing (recommended): GitHub Pages

```bash
# Install Git and GitHub CLI on Windows
winget install --id Git.Git -e --source winget
winget install --id GitHub.cli -e --source winget

# initialize and publish
cd "C:\Users\Shree\Documents\StudyBase"
git init
git add .
git commit -m "Initial commit: Study Base website"
git branch -M main
gh auth login
gh repo create studybase --public --source=. --remote=origin --push
# Then enable Pages in repository Settings → Pages (select branch: main / folder: /)
```

If you prefer Netlify or Vercel, you can deploy by connecting a GitHub repo or using drag-and-drop deploy on Netlify.
