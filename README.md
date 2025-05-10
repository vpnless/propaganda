# VPNless Homepage

This project uses [Zensical](https://zensical.org/), the static site generator from the Material for MkDocs team.

## Local development

Install dependencies into a local folder:

```bash
python3 -m pip install --target ./.pydeps zensical
```

Run the development server:

```bash
PYTHONPATH=./.pydeps python3 -m zensical serve
```

Build static files:

```bash
PYTHONPATH=./.pydeps python3 -m zensical build
```
