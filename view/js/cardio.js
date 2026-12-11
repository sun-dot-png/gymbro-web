const list = document.getElementById("cardio-list")
if(list){
    fetch("/api/cardio")
    .then(res => res.json())
    .then(activities => {
        list.innerHTML = activities.map(act => `
            <div class="col-12 col-md-4">
                <div class="card glass-card border-secondary shadow overflow-hidden h-100">
                    <img src="./assets/${act.image}" class="img-fluid w-100 object-fit-cover" style="height: 220px;" alt="${act.name}">
                    <div class="card-body text-center p-2">
                        <small class="text-light">${act.name}</small>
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