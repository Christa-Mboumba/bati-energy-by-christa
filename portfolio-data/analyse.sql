-- Vue agrégée, utilisable par Power BI ou SQLite.
SELECT site, SUM(capex_eur) AS capex, SUM(opex_eur) AS opex, SUM(opex_eur-budget_opex_eur) AS ecart_budget, SUM(co2_t) AS emissions_t, SUM(co2_evite_t) AS evitees_t FROM reporting GROUP BY site ORDER BY opex DESC;
-- Uniquement pour 02-capex-decarbonation (grain annuel).
SELECT action, SUM(capex_eur) AS capex, SUM(economie_eur) AS economie_annuelle, CASE WHEN SUM(economie_eur)>0 THEN SUM(capex_eur)/SUM(economie_eur) END AS retour_ans FROM reporting GROUP BY action;
-- Uniquement pour 03-maintenance-performance.
SELECT site, SUM(heures_arret) AS heures_arret, SUM(interventions) AS interventions, SUM(opex_eur) AS cout_total FROM reporting GROUP BY site ORDER BY heures_arret DESC;
