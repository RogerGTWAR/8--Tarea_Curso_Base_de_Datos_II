CREATE VIEW DimMateriales AS
SELECT 
    m.MaterialID,
    m.NombreProducto,
    m.UnidadDeMedida,
    m.CantidadEnStock,
    m.PrecioUnitario,
    c.CategoriaID,
    c.NombreCategoria,
    pr.ProveedorID,
    pr.NombreEmpresa AS NombreProveedor
FROM Materiales m
JOIN Categorias c ON m.CategoriaID = c.CategoriaID
JOIN Proveedores pr ON m.ProveedorID = pr.ProveedorID;

CREATE or alter VIEW DimFecha AS
SELECT DISTINCT 
    FechaInicio AS FechaID,
    YEAR(FechaInicio) AS Año,
    DATEPART(QUARTER, FechaInicio) AS Trimestre,
    MONTH(FechaInicio) AS Mes,
    DATENAME(MONTH, FechaInicio) AS Nombre_Mes
FROM Servicios;

CREATE VIEW DimCliente AS
SELECT *FROM Clientes;


CREATE OR ALTER VIEW DimServicio AS
SELECT *FROM Servicios 


CREATE or Alter VIEW DimProyecto AS
SELECT * FROM Proyectos


CREATE or Alter VIEW DimAvaluo AS
SELECT * FROM Avaluos 

CREATE OR ALTER VIEW Hechos_Detalles_Servicios AS
SELECT
    sd.Servicio_DetalleID,
    s.ServicioID,
    sd.MaterialID,
    a.AvaluoID,
    c.ClienteID,
    m.ProveedorID,
    p.ProyectoID,
    p.FechaInicio AS FechaID,

    SUM(s.Cantidad) AS TotalCantidad,
    SUM(s.Total) AS TotalServicio,
    AVG(sd.PrecioUnitario) AS PrecioPromedioMaterial,
    MIN(s.FechaInicio) AS FechaInicioServicio,
    MAX(s.FechaFin) AS FechaFinServicio,
    DATEDIFF(DAY, MIN(s.FechaInicio), MAX(s.FechaFin)) AS DuracionServicioDias,

    MIN(a.FechaInicio) AS FechaInicioAvaluo,
    MAX(a.FechaFin) AS FechaFinAvaluo,
    DATEDIFF(DAY, MIN(a.FechaInicio), MAX(a.FechaFin)) AS DuracionAvaluoDias,

    COUNT(DISTINCT sd.MaterialID) AS MaterialesPorServicio,
    COUNT(*) AS RegistrosDetalle

FROM Servicios_Detalles sd
JOIN Servicios s ON sd.ServicioID = s.ServicioID
JOIN Avaluos a ON s.AvaluoID = a.AvaluoID
JOIN Proyectos p ON a.ProyectoID = p.ProyectoID
JOIN Clientes c ON p.ClienteID = c.ClienteID
JOIN Materiales m ON sd.MaterialID = m.MaterialID

GROUP BY
    sd.Servicio_DetalleID,
    s.ServicioID,
    sd.MaterialID,
    a.AvaluoID,
    c.ClienteID,
    m.ProveedorID,
    p.ProyectoID,
    p.FechaInicio;

