USE [ExamenBcknd]
GO

/****** Objeto: Table [dbo].[Tareas] Fecha de script: 23/07/2026 12:31:26 a. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Tareas](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Titulo] [nvarchar](200) NULL,
	[Descripcion] [nvarchar](max) NULL,
	[IdPrioridad] [int] NOT NULL,
	[FechaCreacion] [datetime] NULL,
	[FechaInicio] [datetime] NULL,
	[FechaFinalizacion] [datetime] NULL,
	[FechaLimite] [datetime] NULL,
	[IdEstatus] [int] NOT NULL,
	[IdUsuarioResponsable] [int] NULL,
 CONSTRAINT [PK_Tareas] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [dbo].[Tareas]  WITH CHECK ADD  CONSTRAINT [FK_Tareas_CatEstatus] FOREIGN KEY([IdEstatus])
REFERENCES [dbo].[CatEstatus] ([EstatusId])
GO

ALTER TABLE [dbo].[Tareas] CHECK CONSTRAINT [FK_Tareas_CatEstatus]
GO

ALTER TABLE [dbo].[Tareas]  WITH CHECK ADD  CONSTRAINT [FK_Tareas_CatPrioridades] FOREIGN KEY([IdPrioridad])
REFERENCES [dbo].[CatPrioridades] ([PrioridadId])
GO

ALTER TABLE [dbo].[Tareas] CHECK CONSTRAINT [FK_Tareas_CatPrioridades]
GO

ALTER TABLE [dbo].[Tareas]  WITH CHECK ADD  CONSTRAINT [FK_Tareas_CatUsuarios] FOREIGN KEY([IdUsuarioResponsable])
REFERENCES [dbo].[CatUsuarios] ([UsuarioId])
GO

ALTER TABLE [dbo].[Tareas] CHECK CONSTRAINT [FK_Tareas_CatUsuarios]
GO


