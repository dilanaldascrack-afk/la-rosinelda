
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
      <section
        id="productos"
        className="bg-[#7DCBE3]/20 px-6 py-20 text-center"
      >
        <h2 className="mb-5 text-3xl font-extrabold text-[#61340E]">
          Nuestros productos
        </h2>

        <p className="text-[#875C38]">
          Muy pronto podrás descubrir nuestro catálogo de sabores.
        </p>

        <div className="mx-auto mt-8 max-w-sm rounded-2xl bg-white p-8 shadow-sm">
          <ShoppingBag size={42} className="mx-auto text-[#BB1F34]" />

          <p className="mt-4 font-bold text-[#61340E]">
            Próximamente nuestro catálogo
          </p>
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
