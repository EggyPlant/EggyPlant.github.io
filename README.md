# EggyPlant.github.io

Personal website of Mikey Chen, served with GitHub Pages at https://eggyplant.github.io/.

Plain HTML, CSS and a little JavaScript; no build step.

## Structure

| Path | What it is |
| --- | --- |
| `index.html` | Home page: about, education, projects, experience, skills, resume, contact |
| `projects.html` | Longer write-ups of each project |
| `resume.html` | In-browser resume viewer with download button |
| `404.html` | Not-found page |
| `assets/css/style.css` | All styles; theme colors are CSS variables at the top |
| `assets/js/main.js` | Mobile menu, scroll effects, active nav link |
| `assets/docs/MikeyChen_resume.pdf` | The resume PDF (replace this file to update it) |
| `assets/img/` | Headshot, resume images, favicon |
| `scripts/render_resume.sh` | Re-renders the resume images after replacing the PDF (`sh scripts/render_resume.sh`) |

## Preview locally

```bash
python3 -m http.server 8000
```

Then open http://localhost:8000.
