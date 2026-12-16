# Model Selection Recommendation

Investigative work to derive features for a model recommendation algorithm for Rosalution.

## Requirements

- Python 3.11+
- uv - Experimenting with using uv package and environment manager for python to run this script  
        `brew install uv`

Optional

- Visual Studio Code
    - Python Extension
    - Jupyter Extension

## Configuration

The notebooks requires the following environment variables to connect, authenticate, and request data from a
Rosalution installation and Monarch Knowledge Graph deployed via Neo4j:

- `ROSALUTION_BASE_URL`
- `ROSALUTION_CLIENT_ID`
- `ROSALUTION_CLIENT_SECRET`
- `MONARCH_NEO4J_URI`

These environment variables can either be sourced within a terminal session or saved in a `.env` file in the project's
root. Visit `<base-rosalution-url-path>/rosalution/account` in a web browser to get your account's Rosalution's API
Client ID and SECRET.

By default, the MONARCH_NEO4J_URI points to the Monarch Initiative's public Neo4j deployment.

Example `{project-root}/.env`

```text
ROSALUTION_BASE_URL=https://local.rosalution.cgds/rosalution
ROSALUTION_CLIENT_ID=your-client-id
ROSALUTION_CLIENT_SECRET=your-client-secret
MONARCH_NEO4J_URI=neo4j+s://neo4j.monarchinitiative.org:7687
```

## Environment Setup

Within the 'model-recommendation-prototype' directory in a terminal create `uv`'s virtual environment and install
dependencies. This will create a virtual environment in `{project_root}/docs/interactive/.env/bin/python`. After
setting up the `uv` virtual environment, create the Jupyter notebook kernel using `uv`. If using visual studio
code, this will be the jupyter notebook kernel used to interact with the jupyter notebooks.

```bash
uv sync
uv run ipython kernel install --user --env VIRTUAL_ENV $(pwd)/.venv --name=rosalution-notebooks
```

### Local Monarch Knowledge Graph Neo4j Deployment

This project includes a dockerized deployment of Monarch Initiative's knowledge graph for running it in
a local deployment instance within Neo4j community edition database. The `docs/interactive/setup-monarchkg.sh`
script automates the provision process setup the necessary directories and retrieve a Neo4j database dump
of the knowledge graph from `cgdslts` long term storage remote using rclone.

```bash
# in docs/interactive
./setup-monarch.sh
docker compose -f docker-compose.monarchkg.yml up -d
```

This makes the deployment available from `http://local.monarchkg.monarch:7687` with default login parameters.

## Running the Notebooks

There are two methods to interact and develop with the Jupyter notebooks; either in a terminal or in visual studio code.

### Running notebooks in visual studio code

1. Ensure the Python and Jupyter extensions are installed.
2. Create a `.env` file in the the workspace root and populate the required variables above.
3. Open the notebook (`.ipynb`) file.
  3.a. If opening in visual studio code the first time, it will prompt you to ask to include the .env file within
       the workspace.  You will need to select the 'yes' option in order for the notebook to load the environment
       variables needed to authenticate with Rosalution.
4. Use the kernel picker in the top right corner in visual studio code to choose Jupyter Notebook kernel that
   `uv` created.  It should be `rosalution-notebooks in {project-root}/docs/interactive/.env/bin/python`. See
   [Visual Studio Code Jupyter Kernel Management documentation](https://code.visualstudio.com/docs/datascience/jupyter-kernel-management)
   and [Using uv with Jupyter](https://docs.astral.sh/uv/guides/integration/jupyter/#using-uv-with-jupyter)
   for more details on selecting the virtual environment to use for the Jupyter kernel.

> **Important note**  
> On MacOS, when using the file explorer to select the interpreter, hidden directories are not shown
> by default. Use the following key-binding 'CMD + SHIFT + .' to show hidden directories in order to select
> `.venv/bin/python` as your interpreter. Also, sometimes when using `finder` on MacOS to select the `uv`
> virtual environment it will resolve the symbolic links to their targeted absolute paths instead
> of using the virtual environments path.  Avoid this by typing in the absolute path to the python
> interpreter within the `uv` virtual environment path in `.venv/bin/python`.

### Running notebook in terminal

1. Make expected environment variables available within the terminal. This can either be done with sourcing the terminal
   session with the `rosalutionrc.sh` script or by creating a `.env` file within the project root to instruct uv to use.

   ```bash
   source rosalutionrc.sh
   ```

2. Run the jupyter notebook service in the `{project-root}/docs/interactive` directory.

   ```bash
   uv run --env-file ../.env --with jupyter jupyter lab
   ```

3. Visit <http://localhost:8888/tree?> in the browser to interact with the Jupyter Notebook

## Debugging D3 Javascript visualizations inside Jupyter Notebook

### Inside VSCode

Run the following command ( CMD + p ), Type ">" to start a command in vscode, then type "Developer: Toggle Developer Tools".
This will open a developer tools console to the right and the same dev tools are available as in a chrome web browser.

### In Browser

Inspect the page and view developer tools console as done when inspecting frontend code.

## Running Unit Tests

Some of the utilities/wrappers have unit tests to simplify running the code outside of the jupyter notebook.
From the `<project root>/docs/interactive` directory run the following

```shell
uv run pytest -s notebooks/tests
```
