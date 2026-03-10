import { LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, Legend, ResponsiveContainer } from 'recharts'

interface BugsReportedChartProps {
  data: {
    proyecto: string
    bugsReportados: number
  }[]
}

export const BugsReportedChart = ({ data }: BugsReportedChartProps) => {
  return (
    <div className="chart-container">
      <h2>Bugs Reportados por Proyecto</h2>
      <ResponsiveContainer width="100%" height={300}>
        <LineChart data={data}>
          <CartesianGrid strokeDasharray="3 3" />
          <XAxis dataKey="proyecto" />
          <YAxis />
          <Tooltip />
          <Legend />
          <Line 
            type="monotone" 
            dataKey="bugsReportados" 
            stroke="#82ca9d" 
            name="Bugs Reportados"
            strokeWidth={2}
          />
        </LineChart>
      </ResponsiveContainer>
    </div>
  )
}
