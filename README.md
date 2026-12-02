# Plásticos SanFCo

Repositorio unificado del sistema de fábrica. Reúne, con su historial completo:

| Carpeta | Origen | Dominio |
|---|---|---|
| `plasticos/` | [pnperalta/PlasticosSF](https://github.com/pnperalta/PlasticosSF) | https://plasticos.sandboxtest.online |
| `modulos/` | [pnperalta/Modulos_Psf](https://github.com/pnperalta/Modulos_Psf) | https://modulos.sandboxtest.online |

## Despliegue (Coolify)

Cada carpeta es un recurso **Docker Compose** independiente en Coolify, apuntando a este repo:

- Plásticos: base directory `/plasticos`, compose `docker-compose.yml`. Publica en el puerto 3000 del servidor.
- Módulos: base directory `/modulos`, compose `docker-compose.yml`. Publica en el puerto 3002 del servidor.

El túnel de Cloudflare "Plasticos" enruta `plasticos.sandboxtest.online → localhost:3000` y
`modulos.sandboxtest.online → localhost:3002`.

## Desarrollo local

Igual que antes en cada carpeta (`psf/`): `npm run dev` para el frontend y `node server.js`
(Módulos, puerto 3000, base `insumos`) o `node src/serverSQL.js` (Plásticos) para el backend.
