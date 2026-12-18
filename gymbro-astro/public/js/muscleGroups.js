const list = document.getElementById("muscle-list")
if(list){
    fetch("/api/muscle-groups")
    .then(res => res.json())
    .then(muscleGroup => {
        list.innerHTML = muscleGroup.map(muscle => `
            <div class="flex w-full flex-col overflow-hidden rounded-md border border-glass-line bg-glass shadow-lg backdrop-blur-md md:w-[calc((100%-3rem)/3)] ">
                <img src="/assets/${muscle.image}" alt="${muscle.name}" class="h-[220px] w-full object-cover">
                <div class="p-2 text-center">
                    <small class="text-sm">${muscle.name}</small>
                </div>
                <div class="mb-6 text-center">
                    <a href="/${muscle.link.replace('.html', '')}" class="inline-block rounded-md border border-lime px-6 py-1.5 text-lime hover:bg-lime hover:text-on-lime">Learn Posture</a>
                </div>
            </div>
    `).join('');
})
.catch(err => {
    console.error(err)
    list.innerHTML = '<p class="text-danger">Cant coneect to information.</p>';
})
}

