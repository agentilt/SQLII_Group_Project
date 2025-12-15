import { Link, Outlet } from 'react-router-dom'
import './App.css'

function App() {
  return (
    <div className="app-shell">
      <header className="app-header">
        <div className="app-brand">
          <span className="brand-title">UCL 2021/22 Showcase</span>
        </div>
        <nav className="app-nav">
          <Link to="/">Overview</Link>
          <Link to="/queries">Queries</Link>
          <Link to="/about">About</Link>
        </nav>
      </header>
      <main className="app-main">
        <Outlet />
      </main>
      <footer className="app-footer">
        <span>Built with React + Vite to visualize the UCL data model.</span>
      </footer>
    </div>
  )
}

export default App
