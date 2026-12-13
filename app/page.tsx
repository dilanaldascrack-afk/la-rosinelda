
import ConstructorHelado from "@/components/ConstructorHelado";
import Image from "next/image";
import { db } from "@/lib/db";

export default async function Home() {
  const resultado = await db.execute(`
    SELECT id, nombre, descripcion, precio_centavos, imagen
    FROM productos
    WHERE activo = 1
    ORDER BY id ASC
  `);

  const productos = resultado.rows.map((producto) => ({
    id: Number(producto.id),
    nombre: String(producto.nombre),
    descripcion: String(producto.descripcion ?? ""),
    precio: (Number(producto.precio_centavos) / 100).toFixed(2),
    imagen: String(producto.imagen),
  }));

  return (
    <main className="min-h-screen bg-white">

      {/* ENCABEZADO */}
      <header className="flex items-center justify-between border-b border-[#D9C090] px-8 py-4">
        <Image
          src="/logo.svg"
          alt="La Rosinelda"
          width={360}
          height={144}
          priority
          className="h-28 w-auto object-contain"
        />

        <nav className="hidden items-center gap-8 font-semibold text-[#61340E] md:flex">
          <a href="#inicio">Inicio</a>
          <a href="#nosotros">Nosotros</a>
          <a href="#productos">Productos</a>
          <a href="#constructor">Constructor</a>
          <a href="#contacto">Contacto</a>
        </nav>

        <a
          href="/admin"
          className="rounded-xl bg-[#BB1F34] px-5 py-3 font-bold text-white"
        >
          Administración
        </a>
      </header>

      {/* BIENVENIDA */}
      <section
        id="inicio"
        className="flex min-h-[480px] flex-col items-center justify-center bg-[#D9C090]/30 px-6 py-20 text-center"
      >
        <span className="mb-5 rounded-full bg-[#FBD356] px-5 py-2 font-bold text-[#61340E]">
          EL SABOR DE COMPARTIR
        </span>

        <h1 className="mb-5 max-w-3xl text-4xl font-extrabold text-[#61340E] md:text-6xl">
          ¡Bienvenidos a La Rosinelda!
        </h1>

        <p className="mb-8 max-w-xl text-lg text-[#875C38]">
          Descubre un mundo de sabores, colores y momentos especiales.
          Tenemos algo delicioso para cada antojo.
        </p>

        <a
          href="#productos"
          className="rounded-xl bg-[#BB1F34] px-8 py-4 font-bold text-white transition hover:bg-[#61340E]"
        >
          Descubrir productos
        </a>
      </section>

      {/* NOSOTROS */}
      <section id="nosotros" className="px-6 py-20 text-center">
        <h2 className="mb-5 text-3xl font-extrabold text-[#61340E]">
          Nuestra pasión son los sabores
        </h2>

        <p className="mx-auto max-w-2xl text-[#875C38]">
          En La Rosinelda queremos compartir momentos especiales
          a través de nuestros deliciosos helados.
        </p>
      </section>

      {/* PRODUCTOS DESDE TURSO */}
      <section id="productos" className="bg-white px-6 py-20">
        <div className="mx-auto max-w-7xl">
          <div className="mb-12 text-center">
            <h2 className="text-4xl font-bold text-[#61340E]">
              Nuestro catálogo
            </h2>

            <p className="mt-3 text-lg text-[#875C38]">
              Descubre las delicias que tenemos para ti.
            </p>
          </div>

          <div className="grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-4">
            {productos.map((producto) => (
              <div
                key={producto.id}
                className="overflow-hidden rounded-2xl border border-[#D9C090] bg-white shadow-md transition hover:-translate-y-1 hover:shadow-xl"
              >
                <div className="relative h-56 w-full">
                  <Image
                    src={producto.imagen}
                    alt={producto.nombre}
                    fill
                    className="object-cover"
                  />
                </div>

                <div className="p-4 text-center">
                  <h3 className="text-lg font-bold text-[#61340E]">
                    {producto.nombre}
                  </h3>

                  <p className="mt-2 text-sm text-[#875C38]">
                    {producto.descripcion}
                  </p>

                  <p className="mt-3 text-xl font-extrabold text-[#BB1F34]">
                    ${producto.precio}
                  </p>
                </div>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* CONSTRUCTOR DE HELADOS */}
      <section id="constructor" className="bg-[#D9C090]/20 px-6 py-20">
        <div className="mx-auto max-w-7xl">
          <ConstructorHelado />
        </div>
      </section>

      {/* CONTACTO */}
      <section id="contacto" className="px-6 py-16 text-center">
        <h2 className="mb-4 text-3xl font-extrabold text-[#61340E]">
          Visítanos
        </h2>

        <p className="text-[#875C38]">
          ¡Será un placer compartir algo delicioso contigo!
        </p>
      </section>

      {/* PIE DE PÁGINA */}
      <footer className="bg-[#61340E] px-6 py-8 text-center text-white">
        <Image
          src="/logo.svg"
          alt="La Rosinelda"
          width={140}
          height={60}
          className="mx-auto mb-4 h-12 w-auto object-contain"
        />

        <p>© 2026 La Rosinelda. Todos los derechos reservados.</p>
      </footer>

    </main>
  );
}
