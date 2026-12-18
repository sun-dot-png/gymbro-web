const list = document.getElementById("categories-list");

if (list) {
  fetch("/api/categories")
    .then(res => res.json())
    .then(categories => {
      list.innerHTML = categories.map(cat => `
        <div class="flex h-full flex-col items-center rounded-xl border border-glass-line bg-glass p-4 text-center shadow-lg transition hover:-translate-y-2">
          <img src="/assets/${cat.image}" alt="${cat.name}" class="my-4 size-[100px] rounded-full object-cover">
          <span class="mb-4 block text-2xl font-bold text-lime">${cat.name} ${cat.emoji}</span>
          <a href="/${cat.link.replace('.html', '')}" class="mt-auto w-full rounded-lg bg-lime px-4 py-2 text-on-lime hover:bg-lime-hover">I would like to know this one</a>
        </div>
      `).join('');
    })
    .catch(err => {
      console.error(err);
      list.innerHTML = '<p class="text-red-500">Can\'t connect to information.</p>';
    });
}