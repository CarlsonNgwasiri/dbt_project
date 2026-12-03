# dbt Project Starter

A dbt project scaffold for developing SQL transformations as version-controlled models. The repository follows dbt's standard layout for models, analyses, macros, seeds, snapshots, and tests. The project configuration currently uses the name `dbt_project` and includes the starter example configuration.

## Repository layout

- `models/` — SQL models and model configuration
- `analyses/` — exploratory SQL analyses
- `macros/` — reusable Jinja/SQL macros
- `seeds/` — small CSV inputs managed by dbt
- `snapshots/` — configuration for tracking changes to source records
- `tests/` — data quality tests
- `dbt_project.yml` — project name, paths, and model defaults

## Requirements

Install dbt Core and the adapter for the warehouse you intend to use. Configure a matching profile in `~/.dbt/profiles.yml`; the project expects a profile named `dbt_project`.

## Common commands

```bash
dbt debug
dbt run
dbt test
```

Run these commands from the repository root after configuring the adapter and profile. Add project-specific models, sources, and tests before relying on this starter for production data. See the [dbt documentation](https://docs.getdbt.com/) for adapter setup and command details.
