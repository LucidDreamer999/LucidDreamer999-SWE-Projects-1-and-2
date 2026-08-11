import Link from 'next/link';

export default function HomePage() {
  return (
    <div style={{ padding: '50px', textAlign: 'center' }}>
      <h1>Welcome to CPEN Department Portal</h1>
      <div style={{ marginTop: '30px' }}>
        <Link href="/login" style={{ marginRight: '15px', padding: '10px 20px', backgroundColor: '#0070f3', color: '#fff', textDecoration: 'none', borderRadius: '5px' }}>Login</Link>
        <Link href="/register" style={{ padding: '10px 20px', backgroundColor: '#28a745', color: '#fff', textDecoration: 'none', borderRadius: '5px' }}>Register</Link>
      </div>
    </div>
  );
}