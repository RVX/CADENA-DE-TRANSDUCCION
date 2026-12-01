document.addEventListener("DOMContentLoaded", function () {
  const STORAGE_KEY = "cadena-transduccion-theme";
  const body = document.body;

  // Buscar el botón placeholder del navbar o crear el botón junto a la búsqueda
  const existingLink = document.querySelector('a[href="#toggle-dark"]');
  if (existingLink && existingLink.parentElement) {
    existingLink.parentElement.remove();
  }

  const btn = document.createElement("button");
  btn.type = "button";
  btn.id = "btn-modo-visual";
  btn.className = "btn-modo-visual";
  btn.setAttribute("aria-label", "Alternar entre modo claro y modo oscuro");

  function aplicarTema(modo) {
    if (modo === "dark") {
      body.classList.add("modo-oscuro");
      body.classList.remove("modo-claro");
      btn.textContent = "Claro";
      btn.title = "Cambiar a modo claro";
    } else {
      body.classList.remove("modo-oscuro");
      body.classList.add("modo-claro");
      btn.textContent = "Oscuro";
      btn.title = "Cambiar a modo oscuro";
    }
    try {
      localStorage.setItem(STORAGE_KEY, modo);
    } catch (e) {}
  }

  btn.addEventListener("click", function (ev) {
    ev.preventDefault();
    const esOscuro = body.classList.contains("modo-oscuro");
    aplicarTema(esOscuro ? "light" : "dark");
  });

  // Insertar justo después del bloque de búsqueda en el navbar
  const navbar = document.querySelector(".navbar");
  const searchBox = navbar ? navbar.querySelector("#quarto-search, .aa-Autocomplete, .search") : null;

  if (navbar && searchBox && searchBox.parentElement) {
    searchBox.parentElement.insertAdjacentElement("afterend", btn);
  } else if (navbar) {
    const rightContainer = navbar.querySelector(".navbar-nav.ms-auto") || navbar;
    rightContainer.appendChild(btn);
  }

  let guardado = "light";
  try {
    guardado = localStorage.getItem(STORAGE_KEY) || "light";
  } catch (e) {}
  aplicarTema(guardado);
});