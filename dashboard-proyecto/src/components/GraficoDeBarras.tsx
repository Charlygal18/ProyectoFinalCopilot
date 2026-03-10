import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, Legend, ResponsiveContainer } from 'recharts'

interface GraficoDeBarrasProps {
  titulo: string
  datos: any[]
  dataKey: string
  color?: string
  nombreBarra?: string
}

export const GraficoDeBarras = ({ 
  titulo, 
  datos, 
  dataKey, 
  color = '#8884d8',
  nombreBarra = dataKey 
}: GraficoDeBarrasProps) => {
  return (
    <div className="chart-container">
      <h2>{titulo}</h2>
      <ResponsiveContainer width="100%" height={300}>
        <BarChart data={datos}>
          <CartesianGrid strokeDasharray="3 3" />
          <XAxis dataKey="proyecto" />
          <YAxis />
          <Tooltip />
          <Legend />
          <Bar dataKey={dataKey} fill={color} name={nombreBarra} />
        </BarChart>
      </ResponsiveContainer>
    </div>
  )
}
