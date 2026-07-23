
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- =============================================
-- Author:		Erika 
-- Create date: 22/07/2026
-- Description:	sp_GetPendingTasks
-- =============================================
CREATE PROCEDURE sp_GetPendingTasks
	
AS
BEGIN
	SET NOCOUNT ON;

	SELECT cu.Nombre AS Usuario,
	SUM(CASE WHEN ce.Nombre = 'Pendiente' THEN 1 ELSE 0 END) AS Total_Pendientes,
    SUM(CASE WHEN t.FechaLimite < GETDATE() THEN 1 ELSE 0 END) AS Total_Vencidas
	FROM Tareas t
	INNER JOIN CatEstatus ce ON t.IdEstatus = ce.EstatusId 
	INNER JOIN CatPrioridades cp ON t.IdPrioridad = cp.PrioridadId
	INNER JOIN CatUsuarios cu ON t.IdUsuarioResponsable = cu.UsuarioId
	GROUP BY cu.Nombre
END
GO
