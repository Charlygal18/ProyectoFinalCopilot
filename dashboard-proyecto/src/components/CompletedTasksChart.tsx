import { GraficoDeBarras } from './GraficoDeBarras'

interface CompletedTasksChartProps {
  data: {
    proyecto: string
    tareasCompletadas: number
  }[]
}

export const CompletedTasksChart = ({ data }: CompletedTasksChartProps) => {
  return (
    <GraficoDeBarras
      titulo="Tareas Completadas por Proyecto"
      datos={data}
      dataKey="tareasCompletadas"
      color="#8884d8"
      nombreBarra="Tareas Completadas"
    />
  )
}
