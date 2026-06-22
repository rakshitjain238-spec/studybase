const themeToggle = document.getElementById('themeToggle');
const menuToggle = document.getElementById('menuToggle');
const mainNav = document.getElementById('mainNav');

if (themeToggle) {
  const stored = localStorage.getItem('studybase-theme');
  if (stored) document.documentElement.setAttribute('data-theme', stored);
  themeToggle.textContent = stored === 'dark' ? 'Light' : 'Dark';

  themeToggle.addEventListener('click', () => {
    const current = document.documentElement.getAttribute('data-theme');
    const next = current === 'dark' ? 'light' : 'dark';
    document.documentElement.setAttribute('data-theme', next);
    localStorage.setItem('studybase-theme', next);
    themeToggle.textContent = next === 'dark' ? 'Light' : 'Dark';
  });
}

if (menuToggle) {
  menuToggle.addEventListener('click', () => {
    mainNav.classList.toggle('show');
  });
}

const searchInput = document.getElementById('globalSearch');
if (searchInput) {
  searchInput.addEventListener('keydown', (event) => {
    if (event.key === 'Enter') {
      window.location.href = 'ncert-solutions.html';
    }
  });
}
