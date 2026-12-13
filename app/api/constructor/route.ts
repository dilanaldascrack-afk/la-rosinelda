
import { db } from "@/lib/db";

export async function GET() {
  try {
    const resultado = await db.execute(`
      SELECT
        p.id,
        p.nombre,
        p.descripcion,
        p.precio_centavos,
        p.imagen,
        c.nombre AS categoria
      FROM productos p
      INNER JOIN categorias c
        ON p.categoria_id = c.id
      WHERE p.activo = 1
        AND c.nombre IN ('Sabores', 'Conos', 'Toppings')
      ORDER BY p.id ASC
    `);

    const productos = resultado.rows.map((producto) => ({
      id: Number(producto.id),
      nombre: String(producto.nombre),
      descripcion: String(producto.descripcion ?? ""),
      precio_centavos: Number(producto.precio_centavos),
      imagen: String(producto.imagen ?? ""),
      categoria: String(producto.categoria),
    }));

    return Response.json({
      mensaje: "Opciones del constructor obtenidas correctamente",
      datos: {
        sabores: productos.filter(
          (producto) => producto.categoria === "Sabores"
        ),
        conos: productos.filter(
          (producto) => producto.categoria === "Conos"
        ),
        toppings: productos.filter(
          (producto) => producto.categoria === "Toppings"
        ),
      },
    });
  } catch (error) {
    console.error("Error en el constructor:", error);

    return Response.json(
      { error: "No se pudieron obtener las opciones del constructor" },
      { status: 500 }
    );
  }
}

