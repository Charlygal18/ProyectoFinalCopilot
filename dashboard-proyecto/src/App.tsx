import { useState, useEffect } from 'react'
import './App.css'
import { CompletedTasksChart } from './components/CompletedTasksChart'
import { BugsReportedChart } from './components/BugsReportedChart'

interface ProjectMetrics {
  proyecto: string
  tareasCompletadas: number
  bugsReportados: number
}

function App() {
  // 1. Crear una propiedad/estado para almacenar las métricas de los proyectos
  const [projectMetrics, setProjectMetrics] = useState<ProjectMetrics[]>([])
  const [loading, setLoading] = useState(true)

  // Función para obtener las métricas de los proyectos
  const fetchProjectMetrics = async () => {
    try {
      // Simulando datos de API - en producción sería una llamada real
      const mockData: ProjectMetrics[] = [
        { proyecto: 'Proyecto A', tareasCompletadas: 45, bugsReportados: 8 },
        { proyecto: 'Proyecto B', tareasCompletadas: 32, bugsReportados: 5 },
        { proyecto: 'Proyecto C', tareasCompletadas: 58, bugsReportados: 12 },
        { proyecto: 'Proyecto D', tareasCompletadas: 41, bugsReportados: 6 },
      ]
      
      // Simular un delay de red
      await new Promise(resolve => setTimeout(resolve, 500))
      
      setProjectMetrics(mockData)
    } catch (error) {
      console.error('Error al obtener las métricas:', error)
    } finally {
      setLoading(false)
    }
  }

  // 2. Usar un hook de ciclo de vida (useEffect) para llamar a fetchProjectMetrics() cuando el componente se inicialice.
  useEffect(() => {
    fetchProjectMetrics()
  }, [])

  return (
    <div className="app">
      {/* 3. Renderizar el título para el dashboard */}
      <h1>Dashboard de Proyectos</h1>
      
      {loading ? (
        <p>Cargando métricas...</p>
      ) : (
        <div className="charts-container">
          {/* 4. Renderizar un componente de gráfico de barras que muestre las tareas completadas por proyecto */}
          <CompletedTasksChart data={projectMetrics} />
          
          {/* 5. Renderizar un componente de gráfico de líneas que muestre los bugs reportados por proyecto */}
          <BugsReportedChart data={projectMetrics} />
        </div>
      )}
    </div>
  )
}

export default App
