export const metadata = {
  title: 'CPEN Department Portal',
  description: 'University of Ghana Computer Engineering Department Portal',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body style={{ margin: 0, fontFamily: 'Arial, sans-serif', backgroundColor: '#f4f6f8' }}>
        {children}
      </body>
    </html>
  );
}