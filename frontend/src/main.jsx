import React from 'react';
import { createRoot } from 'react-dom/client';

function App() {
  return (
    <main>
      <h1>SementeConecta</h1>
      <p>Sistema de Gestão de Doações para ONGs.</p>
    </main>
  );
}

createRoot(document.getElementById('root')).render(<App />);
