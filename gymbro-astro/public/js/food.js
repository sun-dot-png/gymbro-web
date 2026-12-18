const list = document.getElementById("nutrition-list");

if (list) {
  fetch("/api/nutrition")
    .then(res => res.json())
    .then(nutrition => {
      list.innerHTML = nutrition.map((topic, i) => `
        <div class="flex w-full flex-col overflow-hidden rounded-md border border-glass-line bg-glass shadow-lg backdrop-blur-md md:w-[calc((100%-3rem)/3)]">
          <img src="/assets/${topic.image}" alt="${topic.name}" class="h-[200px] w-full object-cover">
          <div class="flex flex-1 flex-col p-4">
            <h4 class="mb-2 text-xl font-medium text-lime">${i + 1}. ${topic.title}</h4>
            <p class="flex-1 text-[0.95rem]">${topic.description}</p>
          </div>
        </div>
      `).join('');
    })
    .catch(err => {
      console.error(err);
      list.innerHTML = '<p class="text-red-500">Can\'t connect to information.</p>';
    });
}