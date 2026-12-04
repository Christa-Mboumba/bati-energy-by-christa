# CVC Insights | Maintenance et performance

18 sites · 12 mois · suivi technique et financier. Cas d'étude indépendant, données synthétiques, aucune donnée employeur.

**Grain** : un site et un mois ; consommations et charges mensuelles simulées.

- [Dashboard web](https://christa-mboumba.github.io/bati-energy-by-christa/portfolio-data/03-maintenance-performance/)
- data.csv : données d'entrée (216 lignes).
- data.js : instantané navigateur ; régénérable à partir de SQLite par build.py.
- ../schema.sql : modèle, référentiel carbone et vue de reporting.
- ../build.py : ETL, contrôles, export et génération du projet Power BI.

Écart OPEX = réalisé − budget ; économies d'énergie valorisées au même prix que la référence. Les références ne sont pas corrigées du climat ni de l'occupation.

Facteurs illustratifs : gaz 0,227 et électricité 0,055 kgCO2e/kWh, hypothèses non certifiées ; vérifier le périmètre et le millésime dans Base Empreinte avant tout usage réel.
