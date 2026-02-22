// frontend/src/App.tsx
import { useEffect, useState } from 'react'

function App() {
  const [projects, setProjects] = useState([]);

  useEffect(() => {
    // This relative path works because of your Vite Proxy (local) 
    // and App Router (cloud)
    fetch('/odata/v4/incident-management/Incidents') 
      .then(res => res.json())
      .then(data => setProjects(data.value || []))
      .catch(err => console.error("Connection failed:", err));
  }, []);

  return (
    <div>
      <h1>Anglo Safety Dashboard</h1>
      <ul>
        {projects.map((p) => <li key={p.ID}>{p.Category}</li>)}
      </ul>
    </div>
  )
}
export default App