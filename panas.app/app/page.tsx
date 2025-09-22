import Link from 'next/link'

export default function Page() {
  const apps = [
    { name: 'Token', href: 'https://token.panas.app', desc: 'Token PANAS en Algorand/TON' },
    { name: 'Fibonacci', href: 'https://fibonacci.panas.app', desc: 'Herramientas Fibonacci' },
    { name: 'Vaser', href: 'https://vaser.panas.app', desc: 'Procedimientos VASER' },
    { name: 'Casares', href: 'https://casares.panas.app', desc: 'RWA y activos' },
    { name: 'Assets', href: 'https://assets.panas.app', desc: 'Gestor de activos' },
    { name: 'P2P2', href: 'https://p2p2.panas.app', desc: 'Pagos P2P no-custodia' },
    { name: 'Games', href: 'https://games.panas.app', desc: 'Juegos' },
    { name: 'Shop', href: 'https://shop.panas.app', desc: 'Tienda' },
    { name: 'Kuchiuyas', href: 'https://kuchiuyas.panas.app', desc: 'NFTs Kuchiuyas' }
  ]
  return (
    <main className="mx-auto max-w-6xl px-6 py-16">
      <section className="text-center mb-12">
        <h1 className="text-4xl font-bold">PANAS Token</h1>
        <p className="mt-4 text-lg text-gray-600">Ecosistema Web3 en Algorand y TON. Telegram como frontend para clientes, wallets y apps.</p>
        <div className="mt-6 flex gap-3 justify-center">
          <Link className="px-4 py-2 bg-black text-white rounded" href="/docs">Docs</Link>
          <Link className="px-4 py-2 bg-gray-200 rounded" href="/status">Status</Link>
        </div>
      </section>
      <section className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4">
        {apps.map(a => (
          <a key={a.name} href={a.href} className="rounded border p-4 hover:shadow transition" target="_blank" rel="noopener noreferrer">
            <div className="font-semibold">{a.name}</div>
            <div className="text-sm text-gray-600">{a.desc}</div>
          </a>
        ))}
      </section>
    </main>
  )
}
