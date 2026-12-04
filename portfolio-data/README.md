# Energy Data Lab — SQL, Python, Power BI et carbone

Trois projets de portfolio indépendants, conçus avec assistance IA. Les données sont entièrement fictives et ne représentent aucun employeur.

[Accéder au portfolio interactif](https://christa-mboumba.github.io/bati-energy-by-christa/portfolio-data/)

- [Energy Finance | Budget et carbone multisite](01-budget-carbone/) — 12 bâtiments · 24 mois · suivi réalisé / budget
- [Capex Carbon | Plan d’investissement](02-capex-decarbonation/) — 36 opérations · scénarios de rénovation · rentabilité
- [CVC Insights | Maintenance et performance](03-maintenance-performance/) — 18 sites · 12 mois · suivi technique et financier

## Architecture
CSV simulé → Python (ingestion et contrôles) → SQLite (tables et vue SQL) → export reporting.csv et data.js → dashboard web / Power BI (connexion ODBC à la vue SQL).

L'instantané web initial est calculé avec les mêmes formules que la vue SQL. Pour reconstruire les bases et les instantanés directement depuis SQL, exécuter `python build.py` dans ce dossier (Python 3.10+, bibliothèque standard). Le script crée une base SQLite par projet et régénère les fichiers PBIP/PBIR également versionnés dans chaque dossier powerbi/, à ouvrir dans Power BI Desktop après configuration ODBC. Voir POWERBI.md. Les fichiers natifs générés n'ont pas été ouverts dans Power BI Desktop dans cet environnement.

## Carbone
Émissions tCO2e = kWh × kgCO2e/kWh / 1000. Évitées = (référence − réel) × facteur / 1000. Facteurs d'exemple (0,055 électricité, 0,227 gaz), non certifiés et sans millésime validé : consulter [Base Empreinte ADEME](https://base-empreinte.ademe.fr/), documenter géographie, unité PCI/PCS, année, périmètre, incertitude et version avant toute utilisation réelle. Pas de séparation Scope 1/2/3 dans cette simulation ; pas d'empreinte travaux ou équipements.

## Assistance IA et gouvernance
L'IA a assisté la conception des cas d'usage, la structuration du modèle de données et la rédaction du code et de la documentation. Les contrôles restent déterministes et vérifiables. Voir IA.md. Ce portfolio ne prétend pas démontrer une expérience professionnelle Power BI ni une collecte réelle de données externes.

## Collecte publique optionnelle
`collect_open_data.py` propose une requête HTTP vers l'API du portail [Base Carbone ADEME](https://data.ademe.fr/datasets/base-carboner), avec stockage JSON brut, URL et date UTC dans SQLite. Le point d'accès n'a pas pu être testé ici ; vérifier son fonctionnement et la structure de réponse. Les valeurs collectées ne remplacent jamais automatiquement les facteurs de simulation.

## Vérification de cette livraison
Les 540 lignes CSV ont été comparées aux instantanés web : identifiants uniques, champs concordants et formules OPEX/CO2e vérifiées, aucune erreur détectée. Exécution Python/SQLite et rendu Power BI Desktop non testés dans cet environnement.
