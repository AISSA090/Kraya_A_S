--1  Les vehicul disponible aujourdhui ?
SELECT v.*
FROM vehicule v
WHERE v.vehicule_id NOT IN (
    SELECT r.vehicule_id
    FROM reservation r
    WHERE r.status IN ('confirmee', 'en_cours')
      AND CURDATE() BETWEEN r.date_de_debut AND r.date_de_fin
);
--2  reservation d'un client donne
SELECT 
    c.nom,
    c.prenom,
    r.reservation_id,
    r.date_de_debut,
    r.date_de_fin,
    r.status,
    v.marque,
    v.modele,
    v.immatriculation
FROM reservation r
INNER JOIN client c ON r.client_id = c.client_id
INNER JOIN vehicule v ON r.vehicule_id = v.vehicule_id
WHERE c.client_id = 1
ORDER BY r.date_de_debut DESC;
--3  chiffres daffaire 
SELECT 
    DATE_FORMAT(date_paiement, '%Y-%m') AS mois,
    SUM(montant) AS chiffre_affaires_centimes,
    ROUND(SUM(montant) / 100, 2) AS chiffre_affaires_dh
FROM paiement
GROUP BY DATE_FORMAT(date_paiement, '%Y-%m')
ORDER BY mois ASC;
--4  clients who never reserved a thing 
SELECT 
    c.client_id,
    c.nom,
    c.prenom,
    c.telephone,
    c.ville
FROM client c
LEFT JOIN reservation r ON c.client_id = r.client_id
WHERE r.reservation_id IS NULL;
--5 cars who  are pricer than the average price of all cars 
SELECT 
    vehicule_id,
    immatriculation,
    marque,
    modele,
    
    prix_par_jour
FROM vehicule
WHERE prix_par_jour > (SELECT AVG(prix_par_jour) FROM vehicule)
ORDER BY prix_par_jour DESC;

--6 Group BY  status

SELECT `status` , COUNT(*) AS nombre_reservations
From reservation
GROUP BY `status`;

--7   clients ayant plus de 2 réservations avec HAVING

SELECT client_id , Count(*) AS nb_reservations
from reservation
GROUP BY client_id
HAVING  Count(*)>2;

--8  Total collected per vehicle
SELECT v.vehicule_id, v.marque, v.modele, SUM(p.montant) AS total_encaisse
from paiement p
INNER JOIN  reservation r ON p.reservation_id = r.reservation_id
INNER JOIN vehicule v ON   v.vehicule_id=r.vehicule_id
GROUP BY   v.vehicule_id, v.marque, v.modele ;
--9    Maintenance scheduled within 30 days
SELECT *
FROM entretien
WHERE date_entretien BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);
 --10  Top 3 most rented vehicles using LIMIT.
  SELECT v.vehicule_id , v.marque , v.modele , Count(r.reservation_id)  AS nb_location
  from vehicule v
  INNER JOIN  reservation r  On r.vehicule=v.vehicule
  GROUP BY  v.vehicule_id , v.marque , v.modele  
  ORDER BY nb_location DESC
  LIMIT 3;