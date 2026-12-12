
import Image from "next/image";
import { ShoppingBag, Menu } from "lucide-react";

export default function Home() {
  return (
    <main className="min-h-screen bg-white">

      {/* ENCABEZADO */}
      <header className="flex items-center justify-between px-8 py-4 border-b border-[#D9C090]">
        <Image
          src="/logo.svg"
          alt="La Rosinelda"
          width={360}
          height={144}
          priority
          className="h-28 w-auto object-contain"
        />

        <nav className="hidden md:flex items-center gap-8 font-semibold text-[#61340E]">
          <a href="#inicio">Inicio</a>
          <a href="#nosotros">Nosotros</a>
          <a href="#productos">Productos</a>
          <a href="#contacto">Contacto</a>
        </nav>

        <a
          href="/admin"
          className="flex items-center gap-2 rounded-xl bg-[#BB1F34] px-5 py-3 font-bold text-white"
        >
          <ShoppingBag size={19} />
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

      {/* PRODUCTOS */}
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
            {[
              ["Copa Rosinelda", "01copa-roisnelda.jpg"],
              ["Copa Tropical", "02copa-tropical.jpg"],
              ["Copa Amor", "03copa-amor.jpg"],
              ["Copa Mix", "04copa-mix.jpg"],
              ["Copa Payaso", "05copa-payaso.jpg"],
              ["Banana Split", "06banana-split.jpg"],
              ["Fresas con crema", "07fresas-con-crema.jpg"],
              ["Duraznos con crema", "08duraznos-con-crema.jpg"],
              ["Ensalada de frutas", "09ensalada-de-frutas.jpg"],
              ["Copa Frisky", "10copa-frisky.jpg"],
              ["Frozen de sabores", "11frozen-de-sabores.jpg"],
              ["Granizado de sabores", "12Granizados-de-sabores.jpg"],
              ["Granizado natural", "13Granizado-Natural.jpg"],
              ["Helados de palo", "14Helados-de-palo.jpg"],
              ["Sánduches", "15Sanduches.jpg"],
              ["Crepes", "16Crepes.jpg"],
              ["Waffles", "17Waffles.jpg"],
              ["Desayuno", "18Desayuno.jpg"],
              ["Afogato", "19Afogato.jpg"],
              ["Late frío", "20Late-Frio.jpg"],
            ].map(([nombre, imagen]) => (
              <div
                key={imagen}
                className="overflow-hidden rounded-2xl border border-[#D9C090] bg-white shadow-md transition hover:-translate-y-1 hover:shadow-xl"
              >
                <div className="relative h-56 w-full">
                  <Image
                    src={`/imagenes/${imagen}`}
                    alt={nombre}
                    fill
                    className="object-cover"
                  />
                </div>

                <div className="p-4 text-center">
                  <h3 className="text-lg font-bold text-[#61340E]">
                    {nombre}
                  </h3>
                </div>
              </div>
            ))}
          </div>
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
