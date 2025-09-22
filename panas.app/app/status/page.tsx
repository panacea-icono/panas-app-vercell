async function fetchHealth(url: string) {
  try {
    const res = await fetch(url, { cache: 'no-store' })
    if (!res.ok) return { status: 'down' }
    const data = await res.json()
    return { status: (data?.status || '').toLowerCase() === 'ok' ? 'ok' : 'down' }
  } catch {
    return { status: 'down' }
  }
}

export default async function Status() {
  const services = [
    { name: 'token', url: process.env.NEXT_PUBLIC_API_BASE_TOKEN || '' },
    { name: 'assets', url: process.env.NEXT_PUBLIC_API_BASE_ASSETS || '' }
  ]
  const results = await Promise.all(services.map(s => fetchHealth(`${s.url}/health`)))
  return (
    <main className="mx-auto max-w-3xl px-6 py-16">
      <h1 className="text-3xl font-bold mb-6">Status</h1>
      <ul className="space-y-3">
        {services.map((s, i) => (
          <li key={s.name} className="flex items-center justify-between rounded border p-3">
            <span className="font-medium">{s.name}</span>
            <span className="text-sm px-2 py-1 rounded text-white" style={{ backgroundColor: results[i].status === 'ok' ? '#16a34a' : '#dc2626' }}>
              {results[i].status.toUpperCase()}
            </span>
          </li>
        ))}
      </ul>
    </main>
  )
}
