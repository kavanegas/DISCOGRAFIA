

SELECT comp.Nombre, c.Titulo 
	FROM Compositor comp
		JOIN CancionCompositor CC ON comp.Id = CC.IdCompositor
		JOIN Cancion C ON CC.IdCancion = C.Id
		WHERE CHARINDEX('JUANES',comp.Nombre) > 0;


SELECT C.Titulo, IT.Id, RT.Ritmo
	FROM Cancion C
		JOIN Interpretacion IT ON C.Id = IT.IdCancion
		JOIN RITMO RT ON IT.IdRitmo = RT.Id
		WHERE CHARINDEX('LLUVIA',C.Titulo) >0


SELECT IE.Nombre AS INTERPRETE, C.Titulo, comp.Nombre AS COMPOSITOR
	FROM Cancion C
		JOIN Interpretacion IT ON C.Id = IT.IdCancion
		JOIN Interprete IE ON IT.IdInterprete = IE.Id
		JOIN Tipo T ON IE.IdTipo = T.Id
		JOIN Ritmo R ON IT.IdRitmo = R.Id
		JOIN CancionCompositor CC ON C.Id = CC.IdCancion
		JOIN Compositor comp ON CC.IdCompositor = comp.Id
	WHERE R.Ritmo = 'BALADA' AND t.Tipo = 'SOLISTA' AND CHARINDEX(IE.Nombre,comp.Nombre) > 0;


SELECT DISTINCT P.Nombre
	FROM Pais P
		JOIN Interprete IE ON P.Id = IE.IdPais
		JOIN Tipo T ON IE.IdTipo = T.Id
		JOIN Interpretacion IT ON IE.Id = IT.IdInterprete
		JOIN Ritmo R ON IT.IdRitmo = R.Id
	WHERE T.Tipo = 'GRUPO' AND R.Ritmo = 'SALSA'


SELECT IE.Nombre, C.Titulo
	FROM Interprete IE
		JOIN Interpretacion IT ON IE.Id = IT.IdInterprete
		JOIN Cancion C ON IT.IdCancion = C.Id
	WHERE C.Titulo IN ('CANDILEJAS','MALAGUENA')


SELECT IE.Nombre, COUNT(IT.IdCancion) AS interpretadas, COUNT(CC.IdCancion) AS compuestas
	FROM Interprete IE
		JOIN Compositor comp ON CHARINDEX(IE.Nombre,comp.Nombre) > 0
		JOIN Interpretacion IT ON IE.Id = IT.IdInterprete
		JOIN CancionCompositor CC ON comp.Id = CC.IdCompositor
	GROUP BY IE.Nombre;

		
		
