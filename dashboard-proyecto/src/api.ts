export interface Proyecto {
  nombre: string;
  tareasCompletadas: number;
  bugsReportados: number;
  horasRegistradas: number;
}

export async function fetchProjectMetrics(): Promise<Proyecto[]> {
  return new Promise((resolve) => {
    setTimeout(() => {
      resolve([
        {
          nombre: "Dashboard Web",
          tareasCompletadas: 45,
          bugsReportados: 8,
          horasRegistradas: 120.5,
        },
        {
          nombre: "API REST",
          tareasCompletadas: 38,
          bugsReportados: 12,
          horasRegistradas: 95.25,
        },
        {
          nombre: "Mobile App",
          tareasCompletadas: 52,
          bugsReportados: 5,
          horasRegistradas: 145.75,
        },
        {
          nombre: "Base de Datos",
          tareasCompletadas: 28,
          bugsReportados: 15,
          horasRegistradas: 87.0,
        },
        {
          nombre: "Autenticación",
          tareasCompletadas: 35,
          bugsReportados: 3,
          horasRegistradas: 72.5,
        },
      ]);
    }, 1000);
  });
}
