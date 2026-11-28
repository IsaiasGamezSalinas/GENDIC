USE msdb
Go --Es lotear tu codigo, es decir define donde termina una instruccion
/*
PROYECTO: P01R01_BD_IGS
AUTOR: Isaias Gamez Salinas
FECHA: 20261127
DESCRIPCIÓN: JOBS
MSDB microsoft sql database





los jobs son tareas programadas en el servidor de SQL que se crean en la base de datos MSDB (Microsoft SQL Database)
SQL SERVER INTEGRTiON serviE
ETL Extract - transform -LOAD

--tarea: crear la contingencia, investigar aerca de los ETLs, investigar
--base de atos steguing son las bases de datos de limpieza de datos,(base de datos de paso)

*/

BEGIN TRANSACTION;
	BEGIN TRY
		IF NOT EXISTS(SELECT 1 FROM dbo.sysjobs WHERE NAME = 'JExecSPGenDicv2')
			BEGIN
				--1 Crear el job
				EXEC sp_add_job
					@job_name = N'JExecSPGenDicv2', --Nombre del Job
					@enabled = 1, --Habilitar el job
                    @description = N'Ejecuta el sp cada 5 miutos';
					--@Start_step_ip = 1,
					--@owner_login_name = N'sa';

--2. Crear el step(paso) que ejecuta el stored procedure
		EXEC sp_add_jobstep
			@job_name = N'JExecSPGenDicv2', --nombre del job
			@step_name = N'Ejecutar mi SP',
			@subsystem = N'TSQL',
			@command = N'EXEC dbo.spConsultarContenidoTablasGenDic', --comando que ejecuta el procedimiento almacenado
			@database_name = N'GenDic', --Reemplaza con tu  base de datos
			-- @on_succe_action = 1 -- Continuar con el siguiente paso o terminar si es el unico
			@retry_attempts = 3,
			--@on_fail_action = 2; --Parar el job si fall
			@retry_interval = 1;

--3. Crear el schedule (programacion) para que se ejecute cada hora
		EXEC sp_add_schedule
			--@job_name = N'JExecSPGenDicv2', --nombre del job
			--@name = N'Respaldo_cada_hora' --Nombre de la progrmacion
			@schedule_name = N'ScheduleJExecSPGenDicv2',
			--@enable = 1, --Habilitar la programacion
			@freq_type = 4, --Frecuencia diaria
			@freq_interval = 1, -- Ejecutar todos los dias
			@freq_subday_type = 4, --Frecuenci de horas
			@freq_subday_interval = 5, --Ejecutar cada 5 minutos
			@active_start_time = 000000, --Hora de inicio (formato HHMMSS), empieza medianoche
			@active_end_time = 235959

--4. Agregar el job al servidor
		EXEC sp_attach_schedule
			@job_name = N'JExecSPGenDicv2',
			@schedule_name = N'ScheduleJExecSPGenDicv2'

--5. Agregar el job al server para que el SQL server Agent lo ejecute
		EXEC dbo.sp_add_jobserver
			@job_name = N'JExecSPGenDicv2',
			@server_name = N'DESKTOP-0H5C4KV' --Cambia por tu servidor
	END
COMMIT TRANSACTION
	END TRY
BEGIN CATCH
	IF @@TRANCOUNT > 0
		BEGIN
			ROLLBACK TRANSACTION;
		END
		PRINT ERROR_MESSAGE();
END CATCH
GO