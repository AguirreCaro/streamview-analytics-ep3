// StreamView Analytics - Evaluación Final Transversal - Consultas de Power Query del dashboard
//
// Cómo se conectan los datos:
//   1. Inicio > Transformar datos > Administrar parámetros: parámetro RutaDatos (Texto) con la carpeta
//        data\processed de este proyecto, CON la barra final.
//        Ejemplo: C:\Users\...\StreamView_Final\data\processed\
//   2. Cada consulta de este archivo lee un CSV de esa carpeta (Editor avanzado).
//
// Las consultas entregan las columnas con los nombres en español que usa el modelo del dashboard; no deben
// devolver los nombres antiguos en inglés (si lo hacen, Power BI elimina las columnas en español y los gráficos
// se rompen).
//
// Importante: los decimales del CSV usan punto (6.62). El tipo se convierte con la cultura "en-US"; si Power BI lo
// interpretara con la configuración regional de Chile, 6.62 se leería como 662.


// ===================== Consulta de la tabla contenido =====================
let
    Origen = Csv.Document(
        File.Contents(RutaDatos & "streamview_powerbi.csv"),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),
    Tipos = Table.TransformColumnTypes(
        Encabezados,
        {
            {"id_contenido", type text}, {"id_fuente", Int64.Type}, {"tipo", type text}, {"titulo", type text},
            {"genero_principal", type text}, {"pais_principal", type text}, {"idioma", type text},
            {"anio_estreno", Int64.Type}, {"anio_incorporacion", type number}, {"decada", Int64.Type},
            {"rating", type number}, {"votos", Int64.Type}, {"popularidad", type number},
            {"presupuesto_usd", type number}, {"ingresos_usd", type number}, {"roi", type number},
            {"financiero_valido", type logical}, {"rating_confiable", type logical}, {"temporadas", type number}
        },
        "en-US"
    )
in
    Tipos


// ===================== Consulta: genero_puente =====================
let
    Origen = Csv.Document(
        File.Contents(RutaDatos & "genero_puente.csv"),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    Encabezados = Table.PromoteHeaders(Origen, [PromoteAllScalars = true]),
    Tipos = Table.TransformColumnTypes(
        Encabezados,
        {{"id_contenido", type text}, {"tipo", type text}, {"genero", type text}},
        "en-US"
    )
in
    Tipos
