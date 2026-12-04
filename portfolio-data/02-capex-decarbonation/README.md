# Capex Carbon | Plan d’investissement

36 opérations · scénarios de rénovation · rentabilité. Cas d'étude indépendant, données synthétiques, aucune donnée employeur.

**Grain** : une opération d'investissement ; consommation annuelle avant/après simulée, CAPEX initial et OPEX annuel.

- [Dashboard web](https://christa-mboumba.github.io/bati-energy-by-christa/portfolio-data/02-capex-decarbonation/)
- data.csv : données d'entrée (36 lignes).
- data.js : instantané navigateur ; régénérable à partir de SQLite par build.py.
- ../schema.sql : modèle, référentiel carbone et vue de reporting.
- ../build.py : ETL, contrôles, export et génération du projet Power BI.

Retour simple = CAPEX / économies annuelles d'énergie positives ; exclut actualisation, variations de maintenance et subventions. Les opérations sont des lots indépendants simulés ; pas de cumul sur un même équipement réel.

Facteurs illustratifs : gaz 0,227 et électricité 0,055 kgCO2e/kWh, hypothèses non certifiées ; vérifier le périmètre et le millésime dans Base Empreinte avant tout usage réel.
