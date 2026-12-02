import mysql from 'mysql2/promise';

// En local usa los valores de siempre (root sin contraseña, base insumos).
// En el servidor se configuran con variables de entorno.
const pool = mysql.createPool({
  host: process.env.DB_HOST || 'localhost',
  port: process.env.DB_PORT ? Number(process.env.DB_PORT) : 3306,
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'insumos',
  waitForConnections: true,
  connectionLimit: 10
});

export default pool;
