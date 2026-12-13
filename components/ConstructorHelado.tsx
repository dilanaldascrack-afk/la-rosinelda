
"use client";

import { useEffect, useState } from "react";

type Producto = {
  id: number;
  nombre: string;
  precio_centavos: number;
};

type DatosConstructor = {
  sabores: Producto[];
  conos: Producto[];
  toppings: Producto[];
};

export default function ConstructorHelado() {
  const [datos, setDatos] = useState<DatosConstructor>({
    sabores: [],
    conos: [],
    toppings: [],
  });

  const [presentacion, setPresentacion] = useState<Producto | null>(null);
  const [sabor, setSabor] = useState<Producto | null>(null);
  const [toppingsSeleccionados, setToppingsSeleccionados] = useState<
    Producto[]
  >([]);

  const [cargando, setCargando] = useState(true);

  useEffect(() => {
    async function cargarOpciones() {
      try {
        const respuesta = await fetch("/api/constructor");
        const resultado = await respuesta.json();

        if (!respuesta.ok) {
          throw new Error("No se pudieron cargar las opciones");
        }

        setDatos(resultado.datos);
      } catch (error) {
        console.error(error);
      } finally {
        setCargando(false);
      }
    }

    cargarOpciones();
  }, []);

  function cambiarTopping(topping: Producto) {
    setToppingsSeleccionados((actuales) =>
      actuales.some((item) => item.id === topping.id)
        ? actuales.filter((item) => item.id !== topping.id)
        : [...actuales, topping]
    );
  }

  const totalCentavos =
    (presentacion?.precio_centavos ?? 0) +
    (sabor?.precio_centavos ?? 0) +
    toppingsSeleccionados.reduce(
      (total, topping) => total + topping.precio_centavos,
      0
    );

  function dinero(centavos: number) {
    return `$${(centavos / 100).toFixed(2)}`;
  }

  if (cargando) {
    return <p>Cargando opciones del helado...</p>;
  }

  return (
    <section className="mx-auto max-w-4xl rounded-2xl bg-white p-6 shadow-lg">
      <h2 className="mb-2 text-3xl font-bold text-[#61340E]">
        Construye tu helado
      </h2>

      <p className="mb-6 text-[#875C38]">
        Elige tus ingredientes y crea una combinación deliciosa.
      </p>

      <h3 className="mb-3 text-xl font-bold text-[#61340E]">
        1. Elige tu presentación
      </h3>

      <div className="mb-6 grid grid-cols-1 gap-3 sm:grid-cols-3">
        {datos.conos.map((cono) => (
          <button
            key={cono.id}
            onClick={() => setPresentacion(cono)}
            className={`rounded-xl border-2 p-4 font-semibold ${
              presentacion?.id === cono.id
                ? "border-[#BB1F34] bg-[#FBD356]"
                : "border-[#D9C090] bg-white"
            }`}
          >
            {cono.nombre}
            <span className="mt-2 block">{dinero(cono.precio_centavos)}</span>
          </button>
        ))}
      </div>

      <h3 className="mb-3 text-xl font-bold text-[#61340E]">
        2. Elige tu sabor
      </h3>

      <div className="mb-6 grid grid-cols-2 gap-3 sm:grid-cols-3">
        {datos.sabores.map((item) => (
          <button
            key={item.id}
            onClick={() => setSabor(item)}
            className={`rounded-xl border-2 p-4 font-semibold ${
              sabor?.id === item.id
                ? "border-[#BB1F34] bg-[#FBD356]"
                : "border-[#D9C090] bg-white"
            }`}
          >
            {item.nombre}
            <span className="mt-2 block">{dinero(item.precio_centavos)}</span>
          </button>
        ))}
      </div>

      <h3 className="mb-3 text-xl font-bold text-[#61340E]">
        3. Agrega tus toppings
      </h3>

      <div className="mb-6 grid grid-cols-2 gap-3 sm:grid-cols-3">
        {datos.toppings.map((item) => {
          const seleccionado = toppingsSeleccionados.some(
            (topping) => topping.id === item.id
          );

          return (
            <button
              key={item.id}
              onClick={() => cambiarTopping(item)}
              className={`rounded-xl border-2 p-4 font-semibold ${
                seleccionado
                  ? "border-[#BB1F34] bg-[#FBD356]"
                  : "border-[#D9C090] bg-white"
              }`}
            >
              {item.nombre}
              <span className="mt-2 block">{dinero(item.precio_centavos)}</span>
            </button>
          );
        })}
      </div>

      <div className="rounded-xl bg-[#61340E] p-5 text-white">
        <h3 className="text-xl font-bold">Tu helado</h3>

        <p className="mt-2">
          Presentación: {presentacion?.nombre ?? "Sin elegir"}
        </p>

        <p>Sabor: {sabor?.nombre ?? "Sin elegir"}</p>

        <p>
          Toppings:{" "}
          {toppingsSeleccionados.length > 0
            ? toppingsSeleccionados.map((item) => item.nombre).join(", ")
            : "Ninguno"}
        </p>

        <p className="mt-4 text-3xl font-bold text-[#FBD356]">
          Total: {dinero(totalCentavos)}
        </p>
      </div>
    </section>
  );
}
