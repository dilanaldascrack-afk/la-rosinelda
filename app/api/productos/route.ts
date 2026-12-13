import { db } from "@/lib/db";

export async function GET() {
  try {
    const resultado = await db.execute(`
      SELECT
        id,
        nombre,
        descripcion,
        precio_centavos,
        categoria_id,
        imagen,
        activo
      FROM productos
      WHERE activo = 1
      ORDER BY id ASC
    `);

    return Response.json({
      mensaje: "Productos obtenidos correctamente",
      datos: resultado.rows,
    });

  } catch (error) {
    console.error("Error al obtener productos:", error);

    return Response.json(
      { error: "No se pudieron obtener los productos" },
      { status: 500 }
    );
  }
}