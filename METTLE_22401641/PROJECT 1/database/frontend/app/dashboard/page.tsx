import { pool } from '@/lib/db';

async function getOutstandingFees() {
  try {
    const res = await pool.query('SELECT cpen_dept.get_outstanding_fees_json() as data');
    return res.rows[0]?.data || [];
  } catch (err) {
    console.error(err);
    return [];
  }
}

export default async function DashboardPage() {
  const feeData = await getOutstandingFees();

  return (
    <div style={{ padding: '40px' }}>
      <h1>CPEN Student Outstanding Fees Dashboard</h1>
      <table border={1} cellPadding={12} style={{ width: '100%', borderCollapse: 'collapse', marginTop: '20px', backgroundColor: '#fff' }}>
        <thead>
          <tr style={{ backgroundColor: '#0070f3', color: '#fff' }}>
            <th>Index Number</th>
            <th>Student Name</th>
            <th>Year Level</th>
            <th>Billed Fees (GHS)</th>
            <th>Paid Fees (GHS)</th>
            <th>Outstanding Balance (GHS)</th>
          </tr>
        </thead>
        <tbody>
          {feeData.map((item: any) => (
            <tr key={item.student_id} style={{ textAlign: 'center' }}>
              <td>{item.index_number}</td>
              <td>{item.full_name}</td>
              <td>{item.year_level}</td>
              <td>{item.total_fees_billed}</td>
              <td>{item.total_fees_paid}</td>
              <td style={{ color: item.outstanding_balance > 0 ? 'red' : 'green', fontWeight: 'bold' }}>
                {item.outstanding_balance}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}