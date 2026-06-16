// =======================
// IMPORTS
// =======================
import express from 'express';
import pool from './db.js';
import bcrypt from 'bcrypt';
import jwt from 'jsonwebtoken';
import multer from 'multer';
import path from 'path';
import { fileURLToPath } from 'url';

// =======================
// CONFIG PATH (ES MODULES)
// =======================
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// =======================
// APP
// =======================
const app = express();
const SECRET_KEY = 'clave_super_secreta'; // luego pásalo a .env

// =======================
// MULTER (IMÁGENES)
// =======================
const upload = multer({
  limits: { fileSize: 2 * 1024 * 1024 } // 2 MB
});

// =======================
// MIDDLEWARES
// =======================
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

// =======================
// JWT MIDDLEWARE
// =======================
function verificarToken(req, res, next) {
  const authHeader = req.headers.authorization;
  if (!authHeader) return res.status(401).json({ error: 'Token requerido' });

  const token = authHeader.split(' ')[1];

  try {
    req.usuario = jwt.verify(token, SECRET_KEY);
    next();
  } catch {
    res.status(401).json({ error: 'Token inválido' });
  }
}

function soloAdmin(req, res, next) {
  if (req.usuario.rol !== 'admin') {
    return res.status(403).json({ error: 'Acceso solo para administradores' });
  }
  next();
}

// =======================
// RUTA INICIAL → LOGIN
// =======================
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'login.html'));
});

// =======================
// LOGIN
// =======================
app.post('/api/login', async (req, res) => {
  const { username, password } = req.body;

  if (!username?.trim() || !password?.trim()) {
    return res.json({ error: 'Usuario y contraseña requeridos' });
  }

  try {
    const result = await pool.query(
      `SELECT id, nombre, username, password_hash, rol
       FROM usuarios
       WHERE username = $1`,
      [username]
    );

    if (result.rowCount === 0) {
      return res.json({ error: 'Usuario no encontrado' });
    }

    const usuario = result.rows[0];
    const valido = await bcrypt.compare(password, usuario.password_hash);

    if (!valido) {
      return res.json({ error: 'Contraseña incorrecta' });
    }

    const token = jwt.sign(
      { id: usuario.id, nombre: usuario.nombre, rol: usuario.rol },
      SECRET_KEY,
      { expiresIn: '24h' }
    );

    //res.json({ mensaje: 'Login correcto', token, rol: usuario.rol });
    res.json({
      mensaje: 'Login correcto',
      token,
      rol: usuario.rol,
      id: usuario.id,
      nombre: usuario.nombre
    });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error en el login' });
  }
});

// =======================
// USUARIOS (ADMIN)
// =======================

// LISTAR
app.get('/api/usuarios', verificarToken, soloAdmin, async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT id, nombre, apellido_paterno, apellido_materno, username, rol
       FROM usuarios
       ORDER BY id DESC`
    );
    res.json(result.rows);
  } catch {
    res.json({ error: 'Error al obtener usuarios' });
  }
});

// CREAR
app.post('/api/usuarios', verificarToken, soloAdmin, async (req, res) => {
  const { nombre, apellido_paterno, apellido_materno, username, rol, password } = req.body;
  if (
    !nombre?.trim() ||
    !username?.trim() ||
    !rol?.trim() ||
    !password?.trim()
  ) {
    return res.json({ error: 'Complete todos los campos obligatorios' });
  }
  if (password.length < 6) {
    return res.json({ error: 'La contraseña debe tener al menos 6 caracteres' });
  }
  try {
    const hash = await bcrypt.hash(password, 10);
    await pool.query(
      `INSERT INTO usuarios
       (nombre, apellido_paterno, apellido_materno, username, password_hash, rol)
       VALUES ($1,$2,$3,$4,$5,$6)`,
      [nombre, apellido_paterno, apellido_materno, username, hash, rol]
    );
    res.json({ mensaje: 'Usuario registrado correctamente' });
  } catch (err) {
    if (err.code === '23505') {
      return res.json({ error: 'El nombre de usuario ya existe' });
    }
    res.json({ error: 'Error al registrar usuario' });
  }
});

// EDITAR
app.put('/api/usuarios/:id', verificarToken, soloAdmin, async (req, res) => {
  const { nombre, apellido_paterno, apellido_materno, username, rol, password } = req.body;

  if (!nombre?.trim() || !username?.trim() || !rol?.trim()) {
    return res.json({ error: 'Complete todos los campos obligatorios' });
  }

  try {
    let query = `
      UPDATE usuarios SET
        nombre=$1,
        apellido_paterno=$2,
        apellido_materno=$3,
        username=$4,
        rol=$5
    `;
    const values = [nombre, apellido_paterno, apellido_materno, username, rol];

    if (password?.trim()) {
      const hash = await bcrypt.hash(password, 10);
      query += `, password_hash=$${values.length + 1}`;
      values.push(hash);
    }

    query += ` WHERE id=$${values.length + 1}`;
    values.push(req.params.id);

    await pool.query(query, values);
    res.json({ mensaje: 'Usuario actualizado correctamente' });

  } catch {
    res.json({ error: 'Error al actualizar usuario' });
  }
});

// ELIMINAR
app.delete('/api/usuarios/:id', verificarToken, soloAdmin, async (req, res) => {
  const result = await pool.query(
    'DELETE FROM usuarios WHERE id=$1 RETURNING id',
    [req.params.id]
  );

  if (result.rowCount === 0) {
    return res.json({ error: 'Usuario no encontrado' });
  }

  res.json({ mensaje: 'Usuario eliminado correctamente' });
});

// =======================
// PACIENTES
// =======================

// LISTAR
app.get('/api/pacientes', verificarToken, async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT id, numero_carnet, nombre, apellido_paterno, apellido_materno,
            fecha_nacimiento, genero, estado_civil, ocupacion,
            procedencia, direccion, telefono, 
            encode(fotografia, 'base64') AS fotografia_base64,
            fotografia_tipo, fecha_registro
     FROM pacientes
     ORDER BY id DESC`
    );
    res.json(result.rows);
  } catch {
    res.json({ error: 'Error al obtener pacientes' });
  }
});

// OBTENER UN PACIENTE POR ID
app.get('/api/pacientes/:id', verificarToken, async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT id, numero_carnet, nombre, apellido_paterno, apellido_materno,
              fecha_nacimiento, genero, estado_civil, ocupacion,
              procedencia, direccion, telefono,
              encode(fotografia, 'base64') AS fotografia_base64,
              fotografia_tipo, fecha_registro
       FROM pacientes
       WHERE id = $1`,
      [req.params.id]
    );

    if (result.rowCount === 0) {
      return res.json({ error: 'Paciente no encontrado' });
    }

    res.json(result.rows[0]);

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al obtener paciente' });
  }
});

// CREAR
app.post('/api/pacientes', verificarToken, upload.single('fotografia'), async (req, res) => {
  const {
    numero_carnet, nombre, apellido_paterno, apellido_materno,
    fecha_nacimiento, genero, estado_civil,
    ocupacion, procedencia, direccion, telefono
  } = req.body;
  if (
    !numero_carnet?.trim() ||
    !nombre?.trim() ||
    !apellido_paterno?.trim() ||
    !fecha_nacimiento ||
    !genero?.trim()
  ) {
    return res.json({ error: 'Complete los campos obligatorios' });
  }
  const result = await pool.query(
    `INSERT INTO pacientes (
        numero_carnet, nombre, apellido_paterno, apellido_materno,
        fecha_nacimiento, genero, estado_civil, ocupacion,
        procedencia, direccion, telefono,
        fotografia, fotografia_tipo
      ) VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13)
      RETURNING id`,
    [
      numero_carnet, nombre, apellido_paterno, apellido_materno,
      fecha_nacimiento, genero, estado_civil, ocupacion,
      procedencia, direccion, telefono,
      req.file?.buffer || null,
      req.file?.mimetype || null
    ]
  );
  res.json({ mensaje: 'Paciente registrado correctamente', id: result.rows[0].id });
});

// EDITAR PACIENTE
app.put(
  '/api/pacientes/:id',
  verificarToken,
  upload.single('fotografia'),
  async (req, res) => {

    const {
      numero_carnet, nombre, apellido_paterno, apellido_materno,
      fecha_nacimiento, genero, estado_civil, ocupacion,
      procedencia, direccion, telefono
    } = req.body;

    if (
      !numero_carnet?.trim() ||
      !nombre?.trim() ||
      !apellido_paterno?.trim() ||
      !fecha_nacimiento ||
      !genero?.trim()
    ) {
      return res.json({ error: 'Complete los campos obligatorios' });
    }

    try {
      let query = `
        UPDATE pacientes SET
          numero_carnet = $1, nombre = $2, apellido_paterno = $3, apellido_materno = $4,
          fecha_nacimiento = $5, genero = $6, estado_civil = $7, ocupacion = $8,
          procedencia = $9, direccion = $10, telefono = $11
      `;

      const values = [
        numero_carnet, nombre, apellido_paterno, apellido_materno,
        fecha_nacimiento, genero, estado_civil, ocupacion,
        procedencia, direccion, telefono
      ];

      // Si se envía nueva foto, se actualiza
      if (req.file) {
        query += `,
          fotografia = $${values.length + 1},
          fotografia_tipo = $${values.length + 2}
        `;
        values.push(req.file.buffer, req.file.mimetype);
      }

      query += ` WHERE id = $${values.length + 1}`;
      values.push(req.params.id);

      const result = await pool.query(query, values);

      if (result.rowCount === 0) {
        return res.json({ error: 'Paciente no encontrado' });
      }

      res.json({ mensaje: 'Paciente actualizado correctamente' });

    } catch (err) {
      console.error(err);
      res.json({ error: 'Error al actualizar paciente' });
    }
  }
);

// ELIMINAR PACIENTE
app.delete(
  '/api/pacientes/:id',
  verificarToken,
  async (req, res) => {
    try {
      const result = await pool.query(
        'DELETE FROM pacientes WHERE id = $1 RETURNING id',
        [req.params.id]
      );

      if (result.rowCount === 0) {
        return res.json({ error: 'Paciente no encontrado' });
      }

      res.json({ mensaje: 'Paciente eliminado correctamente' });

    } catch (err) {
      console.error(err);
      res.json({ error: 'Error al eliminar paciente' });
    }
  }
);

// =======================
// USUARIOS_PACIENTES
// =======================

//LISTAR TODAS
app.get('/api/asignaciones', verificarToken, async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT up.id,
             u.id AS usuario_id,
             u.nombre || ' ' || u.apellido_paterno AS usuario,
             p.id AS paciente_id,
             p.nombre || ' ' || p.apellido_paterno AS paciente,
             up.fecha_asignacion
      FROM usuarios_pacientes up
      JOIN usuarios u ON u.id = up.usuario_id
      JOIN pacientes p ON p.id = up.paciente_id
      ORDER BY up.fecha_asignacion DESC
    `);
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al listar asignaciones' });
  }
});

//PACIENTES DE UN USUARIO
app.get('/api/asignaciones/usuario/:id', verificarToken, async (req, res) => {
  try {
    const usuarioId = req.params.id;

    // Un usuario normal solo puede ver sus propios pacientes
    if (req.usuario.rol !== 'admin' && req.usuario.id != usuarioId) {
      return res.status(403).json({ error: 'Acceso denegado' });
    }

    const result = await pool.query(`
      SELECT
        p.id,
        p.numero_carnet,
        p.nombre,
        p.apellido_paterno,
        p.apellido_materno,
        p.fecha_nacimiento,
        p.genero,
        p.estado_civil,
        p.ocupacion,
        p.procedencia,
        p.direccion,
        p.telefono,
        encode(p.fotografia, 'base64') AS fotografia_base64,
        p.fotografia_tipo
      FROM usuarios_pacientes up
      JOIN pacientes p ON p.id = up.paciente_id
      WHERE up.usuario_id = $1
      ORDER BY p.apellido_paterno
    `, [usuarioId]);

    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al obtener pacientes del usuario' });
  }
});

// ASIGNAR PACIENTE A USUARIO
app.post('/api/asignaciones', verificarToken, async (req, res) => {
  try {
    const { usuario_id, paciente_id } = req.body;

    if (!usuario_id || !paciente_id) {
      return res.json({ error: 'Datos incompletos' });
    }

    // Evitar duplicados
    const existe = await pool.query(
      'SELECT 1 FROM usuarios_pacientes WHERE usuario_id=$1 AND paciente_id=$2',
      [usuario_id, paciente_id]
    );

    if (existe.rowCount > 0) {
      return res.json({ error: 'El paciente ya está asignado a este usuario' });
    }

    await pool.query(
      'INSERT INTO usuarios_pacientes (usuario_id, paciente_id) VALUES ($1, $2)',
      [usuario_id, paciente_id]
    );

    res.json({ mensaje: 'Paciente asignado correctamente' });

  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al asignar paciente' });
  }
});

//QUITAR ASIGNACION
app.delete('/api/asignaciones/:id', verificarToken, async (req, res) => {
  try {
    const result = await pool.query(
      'DELETE FROM usuarios_pacientes WHERE id = $1 RETURNING id',
      [req.params.id]
    );

    if (result.rowCount === 0) {
      return res.json({ error: 'Asignación no encontrada' });
    }

    res.json({ mensaje: 'Asignación eliminada correctamente' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al eliminar asignación' });
  }
});

// =======================
// DIETAS
// =======================

// LISTAR DIETAS
app.get('/api/dietas', verificarToken, async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT *
      FROM dietas
      ORDER BY fecha_creacion DESC
    `);

    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al obtener dietas' });
  }
});

// OBTENER DIETA POR ID
app.get('/api/dietas/:id', verificarToken, async (req, res) => {
  try {
    const { id } = req.params;

    const result = await pool.query(
      'SELECT * FROM dietas WHERE id = $1',
      [id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Dieta no encontrada' });
    }

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al obtener la dieta' });
  }
});

// CREAR DIETA
app.post('/api/dietas', verificarToken, async (req, res) => {
  try {
    const {
      nombre,
      peso,
      talla,
      nivel_actividad,
      calorias,

      // Datos bioquímicos
      glucosa,
      hba1c,
      colesterol_total,
      ldl,
      hdl,
      trigliceridos,
      albumina,
      proteinas_totales,
      hemoglobina,
      ferritina,
      calcio,
      fosforo,
      vitamina_d,
      vitamina_b12
    } = req.body;

    // Validación mínima obligatoria
    if (!nombre || !peso || !talla || !nivel_actividad || !calorias) {
      return res.status(400).json({ error: 'Datos obligatorios incompletos' });
    }

    const result = await pool.query(
      `
      INSERT INTO dietas (
        nombre, peso, talla, nivel_actividad, calorias,
        glucosa, hba1c,
        colesterol_total, ldl, hdl, trigliceridos,
        albumina, proteinas_totales,
        hemoglobina, ferritina,
        calcio, fosforo,
        vitamina_d, vitamina_b12
      )
      VALUES (
        $1, $2, $3, $4,
        $5, $6,
        $7, $8, $9, $10,
        $11, $12,
        $13, $14,
        $15, $16,
        $17, $18, $19
      )
      RETURNING *
      `,
      [
        nombre,
        peso,
        talla,
        nivel_actividad,
        calorias,
        glucosa ?? null,
        hba1c ?? null,
        colesterol_total ?? null,
        ldl ?? null,
        hdl ?? null,
        trigliceridos ?? null,
        albumina ?? null,
        proteinas_totales ?? null,
        hemoglobina ?? null,
        ferritina ?? null,
        calcio ?? null,
        fosforo ?? null,
        vitamina_d ?? null,
        vitamina_b12 ?? null
      ]
    );

    res.status(201).json({
      mensaje: 'Dieta creada correctamente',
      dieta: result.rows[0]
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al crear la dieta' });
  }
});

// EDITAR DIETA
app.put('/api/dietas/:id', verificarToken, async (req, res) => {
  try {
    const { id } = req.params;

    const {
      nombre,
      peso,
      talla,
      nivel_actividad,
      calorias,

      // Datos bioquímicos
      glucosa,
      hba1c,
      colesterol_total,
      ldl,
      hdl,
      trigliceridos,
      albumina,
      proteinas_totales,
      hemoglobina,
      ferritina,
      calcio,
      fosforo,
      vitamina_d,
      vitamina_b12
    } = req.body;

    const result = await pool.query(
      `
      UPDATE dietas
      SET
        nombre = $1,
        peso = $2,
        talla = $3,
        nivel_actividad = $4,
        calorias = $5,
        glucosa = $6,
        hba1c = $7,
        colesterol_total = $8,
        ldl = $9,
        hdl = $10,
        trigliceridos = $11,
        albumina = $12,
        proteinas_totales = $13,
        hemoglobina = $14,
        ferritina = $15,
        calcio = $16,
        fosforo = $17,
        vitamina_d = $18,
        vitamina_b12 = $19
      WHERE id = $20
      RETURNING *
      `,
      [
        nombre,
        peso,
        talla,
        nivel_actividad,
        calorias,
        glucosa ?? null,
        hba1c ?? null,
        colesterol_total ?? null,
        ldl ?? null,
        hdl ?? null,
        trigliceridos ?? null,
        albumina ?? null,
        proteinas_totales ?? null,
        hemoglobina ?? null,
        ferritina ?? null,
        calcio ?? null,
        fosforo ?? null,
        vitamina_d ?? null,
        vitamina_b12 ?? null,
        id
      ]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Dieta no encontrada' });
    }

    res.json({
      mensaje: 'Dieta actualizada correctamente',
      dieta: result.rows[0]
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al actualizar la dieta' });
  }
});

// ELIMINAR DIETA
app.delete('/api/dietas/:id', verificarToken, async (req, res) => {
  try {
    const { id } = req.params;

    const result = await pool.query(
      'DELETE FROM dietas WHERE id = $1 RETURNING *',
      [id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Dieta no encontrada' });
    }

    res.json({ mensaje: 'Dieta eliminada correctamente' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al eliminar la dieta' });
  }
});

// =======================
// PACIENTES_DIETAS
// =======================

// ASIGNAR DIETA A PACIENTE
app.post('/api/pacientes-dietas', verificarToken, async (req, res) => {
  try {
    const { paciente_id, dieta_id } = req.body;

    if (!paciente_id || !dieta_id) {
      return res.json({ error: 'Paciente y dieta son obligatorios' });
    }

    await pool.query(`
      INSERT INTO pacientes_dietas (paciente_id, dieta_id)
      VALUES ($1, $2)
      ON CONFLICT (paciente_id, dieta_id) DO NOTHING
    `, [paciente_id, dieta_id]);

    res.json({ mensaje: 'Dieta asignada correctamente' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al asignar dieta' });
  }
});

// DIETAS DE UN PACIENTE
app.get('/api/pacientes/:id/dietas', verificarToken, async (req, res) => {
  try {
    const pacienteId = req.params.id;

    const result = await pool.query(`
      SELECT d.*, pd.fecha_asignacion
      FROM pacientes_dietas pd
      JOIN dietas d ON d.id = pd.dieta_id
      WHERE pd.paciente_id = $1
      ORDER BY pd.fecha_asignacion DESC
    `, [pacienteId]);

    res.json(result.rows);

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al obtener dietas del paciente' });
  }
});

// PACIENTES DE UNA DIETA
app.get('/api/dietas/:id/pacientes', verificarToken, async (req, res) => {
  try {
    const dietaId = req.params.id;

    const result = await pool.query(`
      SELECT p.*, pd.fecha_asignacion
      FROM pacientes_dietas pd
      JOIN pacientes p ON p.id = pd.paciente_id
      WHERE pd.dieta_id = $1
      ORDER BY pd.fecha_asignacion DESC
    `, [dietaId]);

    res.json(result.rows);

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al obtener pacientes de la dieta' });
  }
});

// DESASIGNAR DIETA
app.delete('/api/pacientes-dietas/:id', verificarToken, async (req, res) => {
  try {
    const id = req.params.id;

    await pool.query(
      'DELETE FROM pacientes_dietas WHERE id = $1',
      [id]
    );

    res.json({ mensaje: 'Dieta desasignada correctamente' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al desasignar dieta' });
  }
});

// =======================
// TIEMPOS DE ALIMENTACIÓN
// =======================

// LISTAR TIEMPOS DE ALIMENTACIÓN
app.get('/api/tiempos-alimentacion', verificarToken, async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT *
      FROM tiempos_alimentacion
      ORDER BY hora ASC
    `);

    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al obtener tiempos de alimentación' });
  }
});

// OBTENER TIEMPO DE ALIMENTACIÓN POR ID
app.get('/api/tiempos-alimentacion/:id', verificarToken, async (req, res) => {
  try {
    const { id } = req.params;

    const result = await pool.query(
      'SELECT * FROM tiempos_alimentacion WHERE id = $1',
      [id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Tiempo de alimentación no encontrado' });
    }

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al obtener el tiempo de alimentación' });
  }
});

// CREAR TIEMPO DE ALIMENTACIÓN
app.post('/api/tiempos-alimentacion', verificarToken, async (req, res) => {
  try {
    const { tipo, hora, descripcion } = req.body;

    if (!tipo || !hora || !descripcion) {
      return res.status(400).json({ error: 'Datos incompletos' });
    }

    const result = await pool.query(
      `
      INSERT INTO tiempos_alimentacion (tipo, hora, descripcion)
      VALUES ($1, $2, $3)
      RETURNING *
      `,
      [tipo, hora, descripcion]
    );

    res.json({
      mensaje: 'Tiempo de alimentación creado correctamente',
      tiempo: result.rows[0]
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al crear el tiempo de alimentación' });
  }
});

// EDITAR TIEMPO DE ALIMENTACIÓN
app.put('/api/tiempos-alimentacion/:id', verificarToken, async (req, res) => {
  try {
    const { id } = req.params;
    const { tipo, hora, descripcion } = req.body;

    if (!tipo || !hora || !descripcion) {
      return res.status(400).json({ error: 'Datos incompletos' });
    }

    const result = await pool.query(
      `
      UPDATE tiempos_alimentacion
      SET tipo = $1,
          hora = $2,
          descripcion = $3
      WHERE id = $4
      RETURNING *
      `,
      [tipo, hora, descripcion, id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Tiempo de alimentación no encontrado' });
    }

    res.json({
      mensaje: 'Tiempo de alimentación actualizado correctamente',
      tiempo: result.rows[0]
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al actualizar el tiempo de alimentación' });
  }
});

// ELIMINAR TIEMPO DE ALIMENTACIÓN
app.delete('/api/tiempos-alimentacion/:id', verificarToken, async (req, res) => {
  try {
    const { id } = req.params;

    const result = await pool.query(
      'DELETE FROM tiempos_alimentacion WHERE id = $1 RETURNING *',
      [id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Tiempo de alimentación no encontrado' });
    }

    res.json({ mensaje: 'Tiempo de alimentación eliminado correctamente' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al eliminar el tiempo de alimentación' });
  }
});

// =======================
// DIETAS_TIEMPOS_ALIMENTACION
// =======================

// ASIGNAR TIEMPO DE ALIMENTACIÓN A DIETA
app.post('/api/dietas-tiempos', verificarToken, async (req, res) => {
  try {
    const { dieta_id, tiempo_alimentacion_id } = req.body;

    if (!dieta_id || !tiempo_alimentacion_id) {
      return res.json({ error: 'Dieta y tiempo de alimentación son obligatorios' });
    }

    await pool.query(`
      INSERT INTO dietas_tiempos_alimentacion (dieta_id, tiempo_alimentacion_id)
      VALUES ($1, $2)
      ON CONFLICT (dieta_id, tiempo_alimentacion_id) DO NOTHING
    `, [dieta_id, tiempo_alimentacion_id]);

    res.json({ mensaje: 'Tiempo de alimentación asignado correctamente a la dieta' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al asignar tiempo de alimentación' });
  }
});

// TIEMPOS DE ALIMENTACIÓN DE UNA DIETA
app.get('/api/dietas/:id/tiempos-alimentacion', verificarToken, async (req, res) => {
  try {
    const dietaId = req.params.id;

    const result = await pool.query(`
      SELECT 
        ta.*, 
        dta.id AS dieta_tiempo_id,
        dta.fecha_asignacion
      FROM dietas_tiempos_alimentacion dta
      JOIN tiempos_alimentacion ta ON ta.id = dta.tiempo_alimentacion_id
      WHERE dta.dieta_id = $1
      ORDER BY ta.hora ASC
    `, [dietaId]);

    res.json(result.rows);

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al obtener tiempos de alimentación de la dieta' });
  }
});

// DIETAS DE UN TIEMPO DE ALIMENTACIÓN
app.get('/api/tiempos-alimentacion/:id/dietas', verificarToken, async (req, res) => {
  try {
    const tiempoId = req.params.id;

    const result = await pool.query(`
      SELECT 
        d.*, 
        dta.fecha_asignacion
      FROM dietas_tiempos_alimentacion dta
      JOIN dietas d ON d.id = dta.dieta_id
      WHERE dta.tiempo_alimentacion_id = $1
      ORDER BY dta.fecha_asignacion DESC
    `, [tiempoId]);

    res.json(result.rows);

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al obtener dietas del tiempo de alimentación' });
  }
});

// DESASIGNAR TIEMPO DE ALIMENTACIÓN DE UNA DIETA
app.delete('/api/dietas-tiempos/:id', verificarToken, async (req, res) => {
  try {
    const id = req.params.id;

    await pool.query(
      'DELETE FROM dietas_tiempos_alimentacion WHERE id = $1',
      [id]
    );

    res.json({ mensaje: 'Tiempo de alimentación desasignado correctamente' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al desasignar tiempo de alimentación' });
  }
});

// =======================
// ALIMENTOS
// =======================

// LISTAR
app.get('/api/alimentos', verificarToken, async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT
        id, tipo, nombre, 
        energia_kcal, proteina_g, grasa_g, cho_total_g, fibra_cruda_g, humedad_g,
        ceniza_g, calcio_mg, fosforo_mg, hierro_mg,
        vitamina_a_ug, tiamina_mg, riboflavina_mg, niacina_mg, vitamina_c_mg,
        fecha_registro
      FROM alimentos
      ORDER BY id DESC
    `);
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al listar alimentos' });
  }
});

// CREAR
app.post('/api/alimentos', verificarToken, async (req, res) => {
  try {
    const {
      tipo, nombre,
      energia_kcal, proteina_g, grasa_g, cho_total_g, fibra_cruda_g, humedad_g,
      ceniza_g, calcio_mg, fosforo_mg, hierro_mg,
      vitamina_a_ug, tiamina_mg, riboflavina_mg, niacina_mg, vitamina_c_mg
    } = req.body;

    if (!tipo?.trim() || !nombre?.trim()) {
      return res.status(400).json({ error: 'Tipo y nombre son obligatorios' });
    }

    const result = await pool.query(`
      INSERT INTO alimentos (
        tipo, nombre, 
        energia_kcal, proteina_g, grasa_g, cho_total_g, fibra_cruda_g, humedad_g,
        ceniza_g, calcio_mg, fosforo_mg, hierro_mg,
        vitamina_a_ug, tiamina_mg, riboflavina_mg, niacina_mg, vitamina_c_mg
      ) VALUES (
        $1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12,$13,$14,$15,$16,$17
      )
      RETURNING id
    `, [
      tipo, nombre,
      energia_kcal, proteina_g, grasa_g, cho_total_g, fibra_cruda_g, humedad_g,
      ceniza_g, calcio_mg, fosforo_mg, hierro_mg,
      vitamina_a_ug, tiamina_mg, riboflavina_mg, niacina_mg, vitamina_c_mg
    ]);

    res.json({
      mensaje: 'Alimento registrado correctamente',
      id: result.rows[0].id
    });

  } catch (err) {
    console.error(err);

    if (err.code === '23505') {
      return res.status(409).json({ error: 'El alimento ya existe' });
    }

    res.status(500).json({ error: 'Error al registrar alimento' });
  }
});

// EDITAR
app.put('/api/alimentos/:id', verificarToken, async (req, res) => {
  try {
    const {
      tipo, nombre,
      energia_kcal, proteina_g, grasa_g, cho_total_g, fibra_cruda_g, humedad_g,
      ceniza_g, calcio_mg, fosforo_mg, hierro_mg,
      vitamina_a_ug, tiamina_mg, riboflavina_mg, niacina_mg, vitamina_c_mg
    } = req.body;

    if (!tipo?.trim() || !nombre?.trim()) {
      return res.status(400).json({ error: 'Tipo y nombre son obligatorios' });
    }

    const result = await pool.query(`
      UPDATE alimentos SET
        tipo = $1, nombre = $2,
        energia_kcal = $3, proteina_g = $4, grasa_g = $5, cho_total_g = $6,
        fibra_cruda_g = $7, humedad_g = $8,
        ceniza_g = $9, calcio_mg = $10, fosforo_mg = $11, hierro_mg = $12,
        vitamina_a_ug = $13, tiamina_mg = $14, riboflavina_mg = $15,
        niacina_mg = $16, vitamina_c_mg = $17
      WHERE id = $18
    `, [
      tipo, nombre,
      energia_kcal, proteina_g, grasa_g, cho_total_g, fibra_cruda_g, humedad_g,
      ceniza_g, calcio_mg, fosforo_mg, hierro_mg,
      vitamina_a_ug, tiamina_mg, riboflavina_mg, niacina_mg, vitamina_c_mg,
      req.params.id
    ]);

    if (result.rowCount === 0) {
      return res.status(404).json({ error: 'Alimento no encontrado' });
    }

    res.json({ mensaje: 'Alimento actualizado correctamente' });

  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al actualizar alimento' });
  }
});

// ELIMINAR
app.delete('/api/alimentos/:id', verificarToken, async (req, res) => {
  try {
    const result = await pool.query(
      'DELETE FROM alimentos WHERE id = $1 RETURNING id',
      [req.params.id]
    );

    if (result.rowCount === 0) {
      return res.json({ error: 'Alimento no encontrado' });
    }

    res.json({ mensaje: 'Alimento eliminado correctamente' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al eliminar alimento' });
  }
});

// =======================
// TIEMPOS_ALIMENTACION_ALIMENTOS
// =======================

// ASIGNAR ALIMENTO A TIEMPO DE ALIMENTACIÓN
app.post('/api/tiempos-alimentacion-alimentos', verificarToken, async (req, res) => {
  try {
    const { tiempo_alimentacion_id, alimento_id, cantidad_g } = req.body;

    if (!tiempo_alimentacion_id || !alimento_id || !cantidad_g) {
      return res.json({ error: 'Tiempo, alimento y cantidad son obligatorios' });
    }

    await pool.query(`
      INSERT INTO tiempos_alimentacion_alimentos
        (tiempo_alimentacion_id, alimento_id, cantidad_g)
      VALUES ($1, $2, $3)
      ON CONFLICT (tiempo_alimentacion_id, alimento_id)
      DO UPDATE SET cantidad_g = EXCLUDED.cantidad_g
    `, [tiempo_alimentacion_id, alimento_id, cantidad_g]);

    res.json({ mensaje: 'Alimento asignado correctamente al tiempo de alimentación' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al asignar alimento al tiempo de alimentación' });
  }
});

// ALIMENTOS DE UN TIEMPO DE ALIMENTACIÓN
app.get('/api/tiempos-alimentacion/:id/alimentos', verificarToken, async (req, res) => {
  try {
    const tiempoId = req.params.id;

    const result = await pool.query(`
      SELECT
        a.*,
        taa.id AS tiempo_alimento_id,
        taa.cantidad_g,
        taa.fecha_asignacion
      FROM tiempos_alimentacion_alimentos taa
      JOIN alimentos a ON a.id = taa.alimento_id
      WHERE taa.tiempo_alimentacion_id = $1
      ORDER BY a.nombre ASC
    `, [tiempoId]);

    res.json(result.rows);

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al obtener alimentos del tiempo de alimentación' });
  }
});

// TIEMPOS DE ALIMENTACIÓN DE UN ALIMENTO
app.get('/api/alimentos/:id/tiempos-alimentacion', verificarToken, async (req, res) => {
  try {
    const alimentoId = req.params.id;

    const result = await pool.query(`
      SELECT
        ta.*,
        taa.cantidad_g,
        taa.fecha_asignacion
      FROM tiempos_alimentacion_alimentos taa
      JOIN tiempos_alimentacion ta ON ta.id = taa.tiempo_alimentacion_id
      WHERE taa.alimento_id = $1
      ORDER BY ta.hora ASC
    `, [alimentoId]);

    res.json(result.rows);

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al obtener tiempos del alimento' });
  }
});

// ACTUALIZAR CANTIDAD DE ALIMENTO
app.put('/api/tiempos-alimentacion-alimentos/:id', verificarToken, async (req, res) => {
  try {
    const { cantidad_g } = req.body;
    const id = req.params.id;

    if (!cantidad_g) {
      return res.json({ error: 'La cantidad es obligatoria' });
    }

    const result = await pool.query(`
      UPDATE tiempos_alimentacion_alimentos
      SET cantidad_g = $1
      WHERE id = $2
      RETURNING *
    `, [cantidad_g, id]);

    if (result.rowCount === 0) {
      return res.json({ error: 'Registro no encontrado' });
    }

    res.json({ mensaje: 'Cantidad actualizada correctamente' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al actualizar cantidad' });
  }
});

// DESASIGNAR ALIMENTO DE UN TIEMPO
app.delete('/api/tiempos-alimentacion-alimentos/:id', verificarToken, async (req, res) => {
  try {
    await pool.query(
      'DELETE FROM tiempos_alimentacion_alimentos WHERE id = $1',
      [req.params.id]
    );

    res.json({ mensaje: 'Alimento eliminado del tiempo de alimentación' });

  } catch (err) {
    console.error(err);
    res.json({ error: 'Error al eliminar alimento del tiempo' });
  }
});



// =======================
// FRECUENCIA INFERIDA DE CONSUMO
// =======================

app.get('/api/pacientes/:id/frecuencia-inferida', verificarToken, async (req, res) => {
  try {
    const pacienteId = req.params.id;

    const result = await pool.query(`
      SELECT
        a.id AS alimento_id,
        a.nombre AS alimento,

        COUNT(DISTINCT pd.dieta_id) AS veces_en_dietas,
        COUNT(DISTINCT taa.tiempo_alimentacion_id) AS veces_en_tiempos,

        SUM(taa.cantidad_g) AS cantidad_total_g,

        ROUND(SUM(
          (taa.cantidad_g / 100.0) * a.energia_kcal
        ), 2) AS energia_total_kcal

      FROM pacientes_dietas pd
      JOIN dietas_tiempos_alimentacion dta
        ON dta.dieta_id = pd.dieta_id
      JOIN tiempos_alimentacion_alimentos taa
        ON taa.tiempo_alimentacion_id = dta.tiempo_alimentacion_id
      JOIN alimentos a
        ON a.id = taa.alimento_id

      WHERE pd.paciente_id = $1

      GROUP BY a.id, a.nombre
      ORDER BY veces_en_tiempos DESC, alimento ASC
    `, [pacienteId]);

    res.json(result.rows);

  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Error al calcular frecuencia inferida' });
  }
});

// =======================
// SERVIDOR
// =======================
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🚀 Servidor activo en http://localhost:${PORT}`);
});