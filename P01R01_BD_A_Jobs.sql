USE msdb
GO

/*
PROYECTO: P01R01_BD_IGS
AUTOR: Isaias Gamez Salinas
FECHA: 20261128
DESCRIPCIÓN: creacion de Contingencia
===================
--Contingencia JOBS
====================
*/

IF EXISTS (SELECT 1 FROM msdb.dbo.sysjobs WHERE name = N'JExecSPGenDicv2')
BEGIN
EXEC msdb.dbo.sp_delete_job
@job_name = N'JExecSPGenDicv2',
@delete_unused_schedule = 1 --;
--@fore_delete
PRINT 'Job y sus recuerdos asociados eliminados';

--borrar duplicados
DECLARE @SCHEDULE_ID INT;
DECLARE cur CURSOR FOR
SELECT @SCHEDULE_ID FROM msdb.dbo.sysschedules WHERE name = N'ScheduleJExecSPGenDicv2';
OPEN cur;
FETCH NEXT FROM cur INTO @SCHEDULE_ID;
WHILE @@FETCH_STATUS = 0
BEGIN
EXEC msdb.dbo.sp_delete_jobschedule @SCHEDULE_ID = @SCHEDULE_ID,
@FORCE_DELETE = 1
FETCH NEXT FROM cur INTO @SCHEDULE_ID;
END
CLOSE cur
DEALLOCATE cur;
PRINT 'Se borraron duplicate'
END
GO

