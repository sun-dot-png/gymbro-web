const list = document.getElementById("exercise-list")
const muscle = list.dataset.muscle

fetch(`api/exercises?muscle=${muscle}`)
.then(res => res.json())
.then(exercises => {
    list.innerHTML = exercises.map(ex => `
      <div class="col-12 col-md-4">
        <div class="card glass-card border-secondary shadow overflow-hidden h-100">
          <img src="./assets/${ex.image}" class="img-fluid w-100 object-fit-cover" style="height: 220px;" alt="${ex.name}">
          <div class="card-body text-center p-2">
            <div class="d-flex flex-column" style="gap: 20px">
              <span class="text-light"><strong>${ex.name} (${ex.target})</strong></span>
              ${ex.steps.map(s => `
                <small class="text-light"><strong>${s.title}:</strong> ${s.detail}</small>
              `).join('')}
            </div>
          </div>
        </div>
      </div>
      `).join('')
})
.catch(err => {
    console.error(err)
    list.innerHTML = '<p class="text-danger">Cant coneect to information.</p>';
})