
import { IceCream, ShoppingBag, LayoutDashboard } from "lucide-react";

export default function Home() {
  return (
    <main className="min-h-screen bg-white">

      <header className="flex items-center justify-between px-8 py-5 border-b border-[#D9C090]">
        <h1 className="text-2xl font-extrabold text-[#61340E]">
          LA ROSINELDA
        </h1>

        <nav className="flex items-center gap-6 text-[#61340E] font-semibold">
          <a href="#inicio">Inicio</a>
          <a href="#nosotros">Nosotros</a>
          <a href="#productos">Productos</a>
        </nav>

        <a
          href="/admin"
          className="flex items-center gap-2 bg-[#BB1F34] text-white px-5 py-3 rounded-xl font-bold"
        >
          <LayoutDashboard size={19} />
          Administración
        </a>
      </header>

      <section
        id="inicio"
        className="flex flex-col items-center text-center px-6 py-24 bg-[#D9C090]/30"
      >
        <div className="bg-[#FBD356] p-5 rounded-full mb-6">
          <IceCream size={48} color="#61340E" />
        </div>

        <h2 className="text-5xl font-extrabold text-[#61340E] mb-5">
          ¡Bienvenidos a La Rosinelda!
        </h2>

        <p className="text-lg text-[#875C38] max-w-xl mb-8">
          Descubre un mundo de sabores, colores y momentos dulces.
          Tenemos algo especial para cada antojo.
        </p>

        <a
          href="#productos"
          className="bg-[#BB1F34] text-white px-8 py-4 rounded-xl font-bold"
        >
          Descubrir productos
        </a>
      </section>

      <section id="nosotros" className="py-16 px-6 text-center">
        <h2 className="text-3xl font-extrabold text-[#61340E] mb-4">
          Nuestra pasión son los sabores
        </h2>

        <p className="max-w-2xl mx-auto text-[#875C38]">
          En La Rosinelda queremos compartir momentos especiales
          a través de nuestros deliciosos helados.
        </p>
      </section>

      <section id="productos" className="py-16 px-6 bg-[#7DCBE3]/20 text-center">
        <h2 className="text-3xl font-extrabold text-[#61340E] mb-4">
          Nuestros productos
        </h2>

        <div className="flex justify-center mt-6">
          <div className="bg-white p-8 rounded-2xl shadow-sm">
            <ShoppingBag size={40} color="#BB1F34" />
            <p className="mt-3 font-bold text-[#61340E]">
              Próximamente descubrirás nuestro catálogo
            </p>
          </div>
        </div>
      </section>

      <footer className="bg-[#61340E] text-white text-center p-6">
        © 2026 La Rosinelda. Todos los derechos reservados.
      </footer>

    </main>
  );
}
