const list = document.getElementById("cardio-list");

if (list) {
  fetch("/api/cardio")
    .then(res => res.json())
    .then(activities => {
      list.innerHTML = activities.map(act => `
        <div class="flex w-full flex-col overflow-hidden rounded-md border border-glass-line bg-glass shadow-lg backdrop-blur-md md:w-[calc((100%-3rem)/3)]">
          <img src="/assets/${act.image}" alt="${act.name}" class="h-[220px] w-full object-cover">
          <div class="p-2 text-center">
            <small class="text-sm text-fg">${act.name}</small>
          </div>
        </div>
      `).join('');
    })
    .catch(err => {
      console.error(err);
      list.innerHTML = '<p class="text-red-500">Can\'t connect to information.</p>';
    });
}