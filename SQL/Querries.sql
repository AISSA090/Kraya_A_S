--1 ) Les vehicul disponible aujourdhui ?
SELECT v.*
FROM vehicule v
WHERE v.vehicule_id NOT IN (
    SELECT r.vehicule_id
    FROM reservation r
    WHERE r.status IN ('confirmee', 'en_cours')
      AND CURDATE() BETWEEN r.date_de_debut AND r.date_de_fin
);
--2 ) reservation d'un client donne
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
--3 ) chiffres daffaire 
SELECT 
    DATE_FORMAT(date_paiement, '%Y-%m') AS mois,
    SUM(montant) AS chiffre_affaires_centimes,
    ROUND(SUM(montant) / 100, 2) AS chiffre_affaires_dh
FROM paiement
GROUP BY DATE_FORMAT(date_paiement, '%Y-%m')
ORDER BY mois ASC;
--4 ) clients who never reserved a thing 
SELECT 
    c.client_id,
    c.nom,
    c.prenom,
    c.telephone,
    c.ville
FROM client c
LEFT JOIN reservation r ON c.client_id = r.client_id
WHERE r.reservation_id IS NULL;
--5 ) cars who  are pricer than the average price of all cars 
SELECT 
    vehicule_id,
    immatriculation,
    marque,
    modele,
    prix_par_jour
FROM vehicule
WHERE prix_par_jour > (SELECT AVG(prix_par_jour) FROM vehicule)
ORDER BY prix_par_jour DESC;
