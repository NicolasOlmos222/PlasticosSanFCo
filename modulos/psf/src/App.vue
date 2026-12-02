<script setup>
// node server.js
// APP.VUE

import { ref, watch } from 'vue'
import { RouterLink, RouterView } from 'vue-router'
import logoClaro from './assets/logopsf.png'
import logoOscuro from './assets/logopsf-oscuro.png'

const menuAbierto = ref(false)

function toggleMenu() {
  menuAbierto.value = !menuAbierto.value
}

// ---------- Modo oscuro ----------
const CLAVE_TEMA = 'tema'

function leerTemaGuardado() {
  try {
    return localStorage.getItem(CLAVE_TEMA) === 'oscuro'
  } catch {
    return false
  }
}

const modoOscuro = ref(leerTemaGuardado())

// immediate: aplica el tema guardado apenas arranca la app
watch(
  modoOscuro,
  (activo) => {
    document.documentElement.classList.toggle('dark', activo)
    document.documentElement.setAttribute('data-bs-theme', activo ? 'dark' : 'light')
    try {
      localStorage.setItem(CLAVE_TEMA, activo ? 'oscuro' : 'claro')
    } catch {}
  },
  { immediate: true }
)
</script>

<template>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

  <div class="app-layout">
    <header class="no-print">
      <img alt="PSF" :src="modoOscuro ? logoOscuro : logoClaro" />

      <!-- Selector de tema: justo debajo del logo -->
      <div class="modo_osc_cla">
        <i
          class="bi bi-brightness-high-fill"
          :class="{ activo: !modoOscuro }"
          title="Tema claro"
          @click="modoOscuro = false"
        ></i>
        <i
          class="bi bi-moon-fill"
          :class="{ activo: modoOscuro }"
          title="Tema oscuro"
          @click="modoOscuro = true"
        ></i>
      </div>

      <nav>
        <div class="tab toggle-tab" @click="toggleMenu">
          <i class="bi bi-file-earmark-ruled-fill"></i>
          <span>Insumos y Materiales</span>
          <i class="bi ms-auto" :class="menuAbierto ? 'bi-chevron-up' : 'bi-chevron-down'"></i>
        </div>

        <nav class="menu_desp" :class="{ abierto: menuAbierto }">
          <RouterLink to="/insumos" class="tab sub-tab">
            <i class="bi bi-list-columns"></i>
            <span>Insumos</span>
          </RouterLink>
          <RouterLink to="/dolar" class="tab sub-tab">
            <i class="bi bi-cash-coin"></i>
            <span>Cambio</span>
          </RouterLink>
          <RouterLink to="/reporte" class="tab sub-tab">
            <i class="bi bi-newspaper"></i>
            <span>Reporte</span>
          </RouterLink>
        </nav>

        <RouterLink to="/formulas" class="tab">
          <i class="bi bi-table"></i>
          <span>Formulas</span>
        </RouterLink>

        <RouterLink to="/pdiario" class="tab">
          <i class="bi bi-receipt"></i>
          <span>Parte Diario</span>
        </RouterLink>

        <RouterLink to="/cmateriales" class="tab">
          <i class="bi bi-clipboard2-fill"></i>
          <span>Comanda de Materiales</span>
        </RouterLink>

        <RouterLink to="/compoProdu" class="tab">
          <i class="bi bi-card-list"></i>
          <span>Composición de Productos</span>
        </RouterLink>

        <RouterLink to="/costeo" class="tab">
          <i class="bi bi-coin"></i>
          <span>Costeo</span>
        </RouterLink>
      </nav>
    </header>

    <main class="app-content">
      <RouterView />
    </main>
  </div>
</template>

<!-- ============ Estilos del menú lateral (scoped) ============ -->
<style scoped>
.app-layout {
  --side-bg: #e9e9e9;
  --side-border: #bbbbbb;
  --side-text: #555555;
  --side-hover-bg: #f5dede;
  --side-hover-text: #ff1818;
  --side-icon: #a60808;
  --side-shadow: rgba(0, 0, 0, 0.08);

  display: flex;
  min-height: 100vh;
  align-items: stretch;
}

html.dark .app-layout {
  --side-bg: #1a1716;
  --side-border: #3a3532;
  --side-text: #cfc7c4;
  --side-hover-bg: #3a1f21;
  --side-hover-text: #ff8a8f;
  --side-icon: #ff6b6b;
  --side-shadow: rgba(0, 0, 0, 0.5);
}

header {
  display: flex;
  flex-direction: column;
  align-items: stretch;
  width: 220px;
  flex-shrink: 0;
  background-color: var(--side-bg);
  border-right: 1px solid var(--side-border);
  box-shadow: 1px 0 2px var(--side-shadow);
  padding: 1rem 0;
  transition: background-color 0.2s, border-color 0.2s;
}

img {
  width: 95%;
  height: auto;
  margin: 0 auto 1rem auto;
}

/* Selector sol / luna */
.modo_osc_cla {
  display: flex;
  justify-content: center;
  gap: 1rem;
  padding-bottom: 1rem;
}

.modo_osc_cla i {
  font-size: 1.2rem;
  color: var(--side-text);
  opacity: 0.45;
  cursor: pointer;
  transition: color 0.15s, opacity 0.15s, transform 0.15s;
}

.modo_osc_cla i:hover {
  transform: scale(1.15);
  opacity: 0.8;
}

.modo_osc_cla i.activo {
  color: var(--side-icon);
  opacity: 1;
}

nav {
  display: flex;
  flex-direction: column;
  width: 100%;
}

.tab {
  display: flex;
  flex-direction: row;
  align-items: center;
  gap: 0.7rem;
  padding: 0.7rem 1.2rem;
  color: var(--side-text);
  text-decoration: none;
  font-size: 0.95rem;
  border-left: 3px solid transparent;
  transition: background-color 0.15s, color 0.15s, border-color 0.15s;
}

.tab i {
  font-size: 1.2rem;
  color: var(--side-icon);
  width: 1.2rem;
  text-align: center;
}

.tab:hover {
  background-color: var(--side-hover-bg);
  color: var(--side-hover-text);
}

.tab.router-link-active {
  color: var(--side-hover-text);
  border-left-color: var(--side-hover-text);
  background-color: var(--side-hover-bg);
  font-weight: 600;
}

.app-content {
  flex: 1;
  min-width: 0;
}

.toggle-tab {
  cursor: pointer;
  justify-content: flex-start;
}

.menu_desp {
  max-height: 0;
  overflow: hidden;
  transition: max-height 0.25s ease;
}

.menu_desp.abierto {
  max-height: 200px;
}

.sub-tab {
  padding-left: 2.4rem;
  font-size: 0.88rem;
}

@media print {
  .no-print {
    display: none !important;
  }

  .app-layout {
    display: block !important;
  }
}
</style>

<!-- ============ MODO OSCURO GLOBAL (sin scoped, a propósito) ============ -->
<style>
html.dark {
  color-scheme: dark; /* scrollbars, selects, spinners de number, checkboxes… */
}

html.dark body {
  background: #141211;
  color: #e6e1df;
}

/* Variables: mismos nombres que usa cada módulo */
html.dark .reporte-app,
html.dark .productos-app,
html.dark .parte-app,
html.dark .comanda-app,
html.dark .costeo-app,
html.dark .formulas-app,
html.dark .composicion-app,
html.dark .about {
  --ink: #e6e1df;
  --ink-soft: #a89f9c;
  --surface: #1f1c1b;
  --bg: #141211;
  --line: #3a3532;
  --accent: #d9363e;
  --accent-dark: #ff8a8f;
  --accent-soft: #3a1f21;
  --danger: #ff8a8f;
  --danger-soft: #3a1f21;
  --ok: #5fd08a;
  --ok-soft: #173324;
  --warn: #f0a63a;
  --header-bg: #2a2523;
  --shadow: 0 1px 2px rgba(0, 0, 0, 0.5), 0 10px 30px -14px rgba(0, 0, 0, 0.7);
}

/* Botón primario: texto blanco y hover en rojo (accent-dark ahora es rosado claro) */
html.dark .btn-primary {
  color: #ffffff;
}
html.dark .btn-primary:hover:not(:disabled) {
  background: #e84c53;
  border-color: #e84c53;
}
html.dark .comanda-app .btn-primary:disabled {
  background: var(--accent);
  border-color: var(--accent);
}

/* Encabezados de tabla (antes: fondo = ink, que ahora es claro) */
html.dark .productos-app thead th,
html.dark .costeo-app .tabla > thead > tr > th {
  background: var(--header-bg);
  color: var(--ink);
}

/* Colores que estaban fijos en los componentes */
html.dark .parte-app .fila-formula {
  background: var(--bg);
}
html.dark .formulas-app tbody tr:nth-child(even) td,
html.dark .composicion-app tbody tr:nth-child(even) td.celda-td {
  background: #25201f;
}
html.dark .btn-icono-borrar:hover {
  background: var(--accent-soft);
}

/* Al imprimir, siempre en claro */
@media print {
  html.dark {
    color-scheme: light;
  }
  html.dark body {
    background: #fff !important;
    color: #000 !important;
  }
}
</style>