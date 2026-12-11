const list = document.getElementById("nutrition-list")
if(list){
    fetch("/api/nutrition")
    .then(res => res.json())
    .then(nutrition => {
        list.innerHTML = nutrition.map((topic, i) => `
            <div class="col-12 col-md-4">
                <div class="card glass-card border-secondary shadow h-100 d-flex flex-column">
                    <img src="./assets/${topic.image}" class="img-fluid w-100 object-fit-cover" style="height: 200px;" alt="${topic.name}">
                    <div class="card-body d-flex flex-column p-3">
                        <h4 class="text-lime">${i + 1}. ${topic.title}</h4>
                        <p class="card-text fs-6 text-light flex-grow-1">${topic.description}</p>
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