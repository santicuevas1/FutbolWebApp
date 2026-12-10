-- Sprint 3: tabla de validación de nacionalidades (CodeType / CodeMast)
-- Type = NACION, Code = código corto, Description = nacionalidad que ve el usuario.
-- Además convierte los valores que ya había en jugador/entrenador (texto) a su código.
SET NAMES utf8mb4;

INSERT INTO CodeType (Type, Description, Comment) VALUES
('NACION', 'Nacionalidades', 'Nacionalidades de jugadores y entrenadores');

INSERT INTO CodeMast (Type, Code, Description) VALUES
('NACION','AR','Argentino'),
('NACION','BE','Belga'),
('NACION','BR','Brasileño'),
('NACION','CO','Colombiano'),
('NACION','DE','Alemán'),
('NACION','EG','Egipcio'),
('NACION','ENG','Inglés'),
('NACION','ES','Español'),
('NACION','FR','Francés'),
('NACION','HU','Húngaro'),
('NACION','IT','Italiano'),
('NACION','MZ','Mozambiqueño'),
('NACION','NL','Neerlandés'),
('NACION','NO','Noruego'),
('NACION','PL','Polaco'),
('NACION','PT','Portugués'),
('NACION','SCO','Escocés'),
('NACION','SI','Esloveno'),
('NACION','UY','Uruguayo');

UPDATE jugador j JOIN CodeMast c ON c.Type='NACION' AND c.Description=j.Nacionalidad SET j.Nacionalidad=c.Code;
UPDATE entrenador e JOIN CodeMast c ON c.Type='NACION' AND c.Description=e.Nacionalidad SET e.Nacionalidad=c.Code;
