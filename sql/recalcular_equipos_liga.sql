-- Recalcula liga.Equipos a partir de los equipos que tiene cada liga.
-- Ejecutar una vez para dejar bien el contador de los datos ya existentes;
-- a partir de ahi lo mantiene el DD de equipo (Update/Backout).
UPDATE liga l
SET l.Equipos = (SELECT COUNT(*) FROM equipo e WHERE e.LigaID = l.ID);

-- Ligas que ya superan su maximo (hay que mover o borrar equipos a mano)
SELECT l.ID, l.Nombre, l.Equipos, l.EquiposMax
FROM liga l
WHERE l.Equipos > l.EquiposMax;
