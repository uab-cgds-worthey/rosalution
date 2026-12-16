<!-- markdownlint-disable-file MD024 -->
# Changelog

## 0.9.1

### Features

- Users with Edit permissions can attach and update additional external resource links on an analysis; such as
  Microsoft OneDrive, Varsome sample, and a Wrike task. These new analysis attachable links are available alongside the
  existing PhenoTips and Monday.com attachment links.
- Added Jupyter notebooks in `docs/interactive` for retrieving and analyzing Rosalution data to interactively explore
  enriching rosalution data with other tooling such as Monarch Initiatives knowledge graph and Diopt's REST API.

### Chores

- Pymongo Async Client and ROSALUTION_KEY management migrated to FastAPI's lifespan function to manage the resources
  explicitly for the duration of the backend service's lifecycle.
- Lazy loading frontend views to dynamically import a frontend view only when the frontend client requests it.
- Created a useAuth composable to simplify integrating the auth store into components and views.
- Migrate backend Pymongo API client to Pymongo AsyncClient API client; subsequently, all database method calls are
  within async methods and use await.
- Backend integration now connects to a live mongodb container manged by the integration test harness; uses
  live database connection to simplify the complexity of interacting with the async mongodb client.
    - Integration tests' live mongodb instance is instantiated as a single node replicate set to support rolling back
      transactions to more efficiently reset database state fixtures in between tests.
- New re-annotate system test to streamline testing re-annotation for analyses.
- Bump all backend python-package dependencies to their latest supported versions for framework improvements and
  security vulnerability resolutions.
    - FastApi updates include improvements for performance of speed and memory efficiency.
    - 'jq' python wrapper updates to jq version 1.8.2.
- Bump all frontend and system testing javascript-package dependencies.
    - Updating Cypress to 15.19.0 for system testing.
- Migrate javascript package management from Classic Yarn to pnpm 11.20.0.
    - Update local development and workflow documentation.
    - Update javascript GitHub Actions workflows to use pnpm.
    - Update Docker build configurations local and production builds.
- Refactored python Docker container startup by moving backend service initialization from the docker compose yaml
  deployment files into the Python backend Dockerfile. The Dockerfile explicitly uses the entrypoint-init.sh as the
  image entrypoint and defines default startup arguments in the images CMD.
- Raise the minimum supported Node.js version to 26.4.
- Standardize Node.js Docker images on trixie-slim to align with Python base container images.
- Upgrade the frontend base image to nginx:1.31.3-alpine3.24.
- Upgrade Traefik to 3.7.10 for local reverse-proxy deployments.
- Upgrade GitHub Actions to the latest supported versions across all workflows.
- Upgrade Cypress to 16.5.0 to avoid known bug with Chrome 158 causing system testing failures. Cypress
  GitHub Action version tags minor & patch versions now for more granular version.

## 0.9.0

### Features

- Introducing Projects as a core feature, enabling analyses to be grouped and access-controlled by project membership.
    - Updated both the frontend and REST API so users only see and access analyses belonging to Projects they are
    members of with authorization checks server‑side.
- Added support for visualizing protein annotations when an analysis contains a Gene and HGVS variant with a RefSeq
  transcript and p dot value.
- TextDataset components support enabling a copy text button via the annotation rendering layout configuration.
- Introduced new keyword in annotation configuration for 'protein' allowing use of an HGVS variant’s p.dot value.
- Add and annotate new omic units to existing analyses, with a reason of interest.
    - Reason of interest is editable for manually added variants when an analysis is in 'Edit Mode'. Manually added
      variants are also removable when an analysis is in 'Edit Mode'.

### Chores

- REST API Benchmarking with [Grafana Lab's k6](https://k6.io/) and Python stack profiler [PyInstrument](https://pyinstrument.readthedocs.io/en/stable/)
- FastAPI version uptick to `0.128.0` to incorporate performance improvements to framework
- Local deployment Traefik reverse proxy to `3.6.8` for compatibility with most recent versions of Docker Desktop
- `vuejs-test-utils` package version uptick to `2.4.6` remove the packages invalid warnings regarding Vue3
  transition components

## 0.8.8-er

### Bugs

- Resolved viewport overflow for content within analysis edge cases.

## 0.8.8

### Features

- The annotations page can select genes & variant of an analysis to view using the page URL's query parameters
- Annotation manifests for analyses are now organized by omic unit, allowing more granular support for versioning of
  annotations.

### Bugs

- Opening an analysis' annotation page in a new tab from the analysis page will correctly select the linked gene and
  variant using the query parameters from its URL.
- The annotation page title will no longer include an additional '| ' when there are no variants in the analysis.
- For analyses that include only a gene, the annotation page will no longer attempt to query a non-existent variant from
  the API.

## 0.8.7

### Features

- Files, links, and existing attachments are attachable to discussion replies within a discussion post thread
- Content for discussion posts and replies support new lines for multiline content
- Soft delete support for posts that have threads. A deleted post placeholder rendered when a post with a thread is
  deleted.  The deleted post author, content, and attachments are deleted.
- Rosalution page titles reflect the name of the analysis being viewed.  Annotation pages include the analysis' name
  along with the selected gene and variant.
- The build version of Rosalution is in the footer of each Rosalution page after login
- Animal model cards are backwards compatible with past and current versions of the JSON schema from Alliance Genome.
- Animal model card titles linkout directly to the animal model from their source database if the URL is available.

### Bugs

- Missing Favicon with rosalution's logo on each Rosalution page now present
- Fixed the styling of Alliance Genome Cards in the Annotation View to display text in a more distinct and readable format.

## 0.8.6

### Bugs

- Catching HTTP Error exceptions from the Python requests module during annotation; Uncaught HTTPError exceptions
  cause the annotation background task in FastAPI to crash without completing annotations in the queue.

## 0.8.5

### Features

- Discussion Post Threads - Users can collaborate by replying to existing discussion posts in a discussion thread in
  order to capture insights and have relevant conversations with other experts to make more robust decisions on an
  analysis in Rosalution. Also includes support to edit and delete replies a user has authored.
- Caching calls to HTTP datasources configured as a dataset, and forge annotation tasks can be enabled to read value
  from the cached call dataset.
- Caching versions in-memory temporarily when processing annotations.  A version is cached used its datasource &
  versioning type.
- Consolidating user experience for Attachments by renaming "Supporting Evidence" to "Attachments" application wide.

### Bugs

- Action menu on an analysis' landing page renders as expected when navigating using the 'backwards navigation'
  button in a browser.
- Titles of attachments on discussions now use ellipses when the attachment titles are too long to fit on the row.
  Full attachment name is visible by hovering over the attachment with a mouse.

### Chores

- Updated Python Backend to not use `datetime.utcnow()` which is being deprecated.
- Revised invalid HTML DOM that mixed `<table>` HTML DOM elements within `<div>`s and `<span>`s.
- Upgrading jq Python module to 1.8.0 to be to support building the backend for Python 3.13+.
- Consolidated administrative script for adding users to a Rosalution deployment.

## 0.8.4

### Features

- Discussion Attachments
- Application and VueJS Dataset Component's CSS maintenance and consolidation to resolve rendering layout challenges
  to support upcoming new annotations to visualize.
- Upgraded to FastAPI from 0.110.1 to 0.115.11 to resolve issue that existed until 0.113.0 in FastAPI.
  [Optional Multiple File Uploads Broken When Using Pydantic v2.3.0 #10280](https://github.com/fastapi/fastapi/discussions/10280)
- Upgraded `python-multipart` package in backend dependencies from version 0.0.18 to version 0.0.20 to take
  advantage of FastAPI's type annotations for improved `python-multipart`.
- New Annotation Task Type, SubprocessAnnotationTask which executes a CLI process to access annotations. Applied
  to running `tabix` cli tool to fetch DITTO scores from CGDS's public LTS, UAB's long term storage available
  via an S3 interface.

### Bugs

- Analyses landing page feed adheres to the CSS grid that structures the application visually. Including the footer,
and card feed representing each analysis.  CSS and HTML DOM streamlined.

## 0.8.3

### Features

- Rendering layout for annotations of genes and variants are configurable without code update.

## 0.8.2

### Features

- New annotation linkouts for COSMIC, and gnomAD4 Variant, and annotations for REVEL and AlphaMissense.  New data source
using OpenCravat. VCF string provided by Ensembl's API is cached in the MongoDB database.
- Updated a row to render datasets horizontal if the associated class is included in the rendering configuration.
Variant annotations were rendering vertically and it was taking too much space.
- Added support for attaching genbank (.gb) files for supporting evidence attachments

### Development

- Minimum NodeJS version increased to v23.4 to support upgrading package dependencies to avoid reported vulnerabilities
- ESlint upgrade to 9 and migrating configuration to flat file config

### Bugs

- Backend starts takes over the shell process allowing it to receive SIGTERM for graceful shutdown

## 0.8.1

### Features

- Composition API Migration for moving towards real-time collaboration
- New annotation linkouts for COSMIC, and gnomAD4 Variant, and annotations for REVEL and AlphaMissense.  New data source
using OpenCravat. VCF string provided by Ensembl's API is cached in the MongoDB database.
- Updated a row to render datasets horizontal if the associated class is included in the rendering configuration.
Variant annotations were rendering vertically and it was taking too much space.
- Analyses have a version manifest of annotation's dataset, source, and version
- Increased VueJS version to 3.5.12 to use TemplateRef as a feature

### Bugs

- Fixed developer API endpoint so that existing analyses can queue their annotations to be rendered again if desired.\

## 0.8.0

### Features

- Support for attaching documents, URLs, and Images to fields on an Analysis landing page.
- HTTPs by default for deployments
- Versioning for Annotations as dictated by configuration
- Analyses have a version manifest of annotation's dataset, source, and version
- Render's annotations for an analysis according to it's version manifest
- Timestamped discussions for analyses to which allow users to create, update, and remove text-based
  messages to each other within an analysis.

### Bugs

- Fixed developer API endpoint so that existing analyses can queue their annotations to be rendered again if desired.

## 0.7.0

### Features

- Support for attaching documents, URLs, and Images to fields on an Analysis landing page.
- HTTPs by default for deployments
- Versioning for Annotations as dictated by configuration
- Analyses have a version manifest of annotation's dataset, source, and version
- Render's annotations for an analysis according to it's version manifest
- Timestamped discussions for analyses to which allow users to create, update, and remove text-based
  messages to each other within an analysis.

## 0.6.0

### Features

- Importing cases for analysis, with support of automated configured annotations of genomic units with support at
  curating evidence for analysis review.
- Attachment of supporting evidence as files or URLs
- Support for researchers entering case relevant information to be disseminated to research team
- Multi image attachment for curated figures for analyses
- Attachment of visual annotations associated with genomic units
- Viewing annotations for the genomic units in a case for analysis
- CAS user login, enabling organizations to connect to their Center Authentication Service for user credentials
- Filtering available analyses by data presented on analysis cards in the analysis feed
- Workflows to change analyses from being in preparation to ready, active, approved, declined, on-hold
- 3rd party attachments to link Monday.com and Phenotips to the specific analysis
