# Power BI Desktop

1. Installer Python 3 et exécuter `python build.py` depuis portfolio-data. Une base `energy.sqlite`, un `reporting.csv` sont créés et le projet versionné `powerbi/Portfolio.pbip` est régénéré dans chaque dossier.
2. Sous Windows, installer un pilote ODBC SQLite 64 bits approuvé ; créer un DSN utilisateur nommé selon le dossier : EnergyPortfolio01, EnergyPortfolio02 ou EnergyPortfolio03, pointant vers le fichier energy.sqlite correspondant.
3. Ouvrir Portfolio.pbip dans une version récente de Power BI Desktop ; autoriser la connexion ODBC, actualiser les données. Le modèle utilise Odbc.Query et la vue reporting, mode Import. Enregistrer en PBIX si souhaité. Les définitions natives sont générées et non testées dans Desktop ici.
4. Si l'ouverture du projet échoue, créer un rapport vide, importer reporting.csv (export SQL) ou coller la requête M de query.pq dans l'éditeur avancé, puis recréer les mesures de measures.dax et les visuels proposés : CAPEX par action, OPEX par site, CO2e par énergie, économies et filtres site/période.

Documentation : https://learn.microsoft.com/fr-fr/power-bi/developer/projects/projects-overview ; https://learn.microsoft.com/fr-fr/powerquery-m/odbc-query
