use DWEvents
go

-- Est-ce qu’il y a plus de visites dans les évènements du matin ou de l’après midi
SELECT TOP 1 sum(NbVisits) AS TotalDeVisites , 
PartieDeJournee = CASE EventTiming
	WHEN 'AM' THEN 'Matin'
	ELSE 'Après-Midi'
END  
FROM factVisits
GROUP BY CASE EventTiming
	WHEN 'AM' THEN 'Matin'
	ELSE 'Après-Midi'
END  
ORDER BY TotalDeVisites DESC;

-- Quels évènements ont le plus de visites (les 3 premiers avec plsu de visites)
SELECT TOP 3 sum(fv.NbVisits) , de.EventName
FROM factVisits fv
left JOIN dimEvents de
ON fv.EventKey = de.EventKey
GROUP BY de.EventName
ORDER BY sum(fv.NbVisits) DESC;

-- Quels évènements ont le moins de visites (les 3 premiers avec moins de visites)
SELECT TOP 3 sum(fv.NbVisits) , de.EventName
FROM factVisits fv
left JOIN dimEvents de
ON fv.EventKey = de.EventKey
GROUP BY de.EventName
ORDER BY sum(fv.NbVisits) ASC;


