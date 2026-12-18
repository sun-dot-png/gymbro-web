const list = document.getElementById("exercise-list");
const muscle = list.dataset.muscle;

fetch(`/api/exercises?muscle=${muscle}`)
  .then(res => res.json())
  .then(exercises => {
    list.innerHTML = exercises.map(ex => `
      <div class="flex w-full flex-col overflow-hidden rounded-md border border-glass-line bg-glass shadow-lg backdrop-blur-md md:w-[calc((100%-3rem)/3)]">
        <img src="/assets/${ex.image}" alt="${ex.name}" class="h-[220px] w-full object-cover">
        <div class="flex flex-col gap-5 p-2 text-center">
          <span class="font-bold">${ex.name} (${ex.target})</span>
          ${ex.steps.map(s => `
            <small class="text-sm"><strong>${s.title}:</strong> ${s.detail}</small>
          `).join('')}
        </div>
      </div>
    `).join('');
  })
  .catch(err => {
    console.error(err);
    list.innerHTML = '<p class="text-red-500">Can\'t connect to information.</p>';
  });