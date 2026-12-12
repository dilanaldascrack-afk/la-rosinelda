
import { db } from "@/lib/db";

export async function GET() {
  try {
    const resultado = await db.execute("SELECT 1 AS conexion");

    return Response.json({
      mensaje: "Conexion con Turso exitosa",
      datos: resultado.rows,
    });
  } catch {
    return Response.json(
      { error: "No se pudo conectar con Turso" },
      { status: 500 }
    );
  }
}

