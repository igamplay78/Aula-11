CREATE TABLE banhos (id INTEGER PRIMARY KEY, dia TEXT, hora TEXT, responsavel TEXT, observacao TEXT, valor TEXT);

INSERT INTO banhos (dia, hora, responsavel, observacao, valor) VALUES
('15/10/2026', '14:00', 'Maria Clara', 'Cachorro bravo', 'R$ 45.00'),
('15/10/2026', '15:30', 'Ana Silva', 'Sem observações', 'R$ 50.00'),
('16/10/2026', '09:00', 'Pedro Santos', 'Tosa higiênica', 'R$ 65.50'),
('16/10/2026', '10:15', 'Ana Silva', 'Nenhuma', 'R$ 40.00');

SELECT * FROM banhos;

UPDATE banhos SET dia = '17/10/2026' WHERE dia = '16/10/2026' AND hora = '09:00';

SELECT * FROM banhos;
