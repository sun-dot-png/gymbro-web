const list = document.getElementById("categories-list")
if(list){
fetch("/api/categories")
.then(res => res.json())
.then(categories => {
    list.innerHTML = categories.map(cat => `
    <div class="col-12 col-md-4">
      <div class="card h-100 glass-card text-white border-secondary shadow text-center p-3 card-hover-effect">
        <img src="./assets/${cat.image}" width="100" height="100" class="mx-auto my-3 rounded-circle object-fit-cover" alt="${cat.name}">
        <div class="card-body d-flex flex-column justify-content-between">
          <span class="header text-lime h4 mb-3 d-block"><strong>${cat.name} ${cat.emoji}</strong></span>
          <a href="${cat.link}" class="btn btn-lime w-100 shadow-sm mt-auto">I would like to know this one</a>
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