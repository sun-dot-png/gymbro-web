const list = document.getElementById("muscle-list")
if(list){
    fetch("/api/muscle-groups")
    .then(res => res.json())
    .then(muscleGroup => {
        list.innerHTML = muscleGroup.map(muscle => `
            <div class="col-12 col-md-4">
                <div class="card glass-card border-secondary shadow overflow-hidden h-100">
                    <img src="./assets/${muscle.image}" class="img-fluid w-100 object-fit-cover" style="height: 220px;" alt="${muscle.name}">
                    <div class="card-body text-center p-2">
                        <small class="text-light">${muscle.name}</small>
                    </div>
                    <div class="mb-4 text-center">
                        <a href="${muscle.link}" class="btn btn-outline-lime px-4">Learn Posture</a>
                    </div>
                </div>
            </div>
    `).join('');
})
.catch(err => {
    console.error(err)
    list.innerHTML = '<p class="text-danger">Cant coneect to information.</p>';
})
}
