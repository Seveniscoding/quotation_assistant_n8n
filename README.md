# AI Quotation Assistant

An AI-powered assistant for managing customer quotations, automating data extraction, and supporting pricing decisions.

**Goal:** Reduce manual workload and enable data-driven quotation strategies.

> **Project Status:** Core functionality has been manually verified.
> Comprehensive functional testing is pending, and automated tests
> are under development due to resource constraints.

## Key Features

- [x] Multi-format input (text, images, and PDFs)
- [x] AI-powered structured data extraction
- [x] Human review and correction
- [x] Structured data storage
- [x] Quotation history search by customer or product
- [x] Excel export
- [ ] Automated email processing (V2)
- [ ] Automatic data storage (V2)
- [ ] External sales and procurement data integration (V3)
- [ ] AI-powered pricing strategy recommendations (V3)

## Usage

### Quotation Entry

Enter customer information and upload supporting documents.

<img src="docs/images/quotation_entry.png" alt="Quotation Entry" width="300">

Review and correct the AI-extracted information before saving.

<img src="docs/images/human_review.png" alt="Human Review" width="300">

### Quotation Search

Search historical quotation records by customer or product.

<img src="docs/images/quotation_search.png" alt="Quotation Search" width="300">

Export quotation records to Excel for further analysis.

<img src="docs/images/excel_export.png" alt="Excel Export" width="300">

## Data Flow

```mermaid
flowchart TD
    A[Manual Input] --> C[AI Data Extraction]
    B[Incoming Email · V2] -.-> C
    C --> D[Human Review]
    D --> E[(Quotation Database)]
    C -.->|Automatic Storage · V2| E
    E --> F[Quotation Search]
    F --> G[Excel Export]

    E -.-> H[AI Pricing Analysis · V3]
    I[(Sales & Procurement Data)] -.-> H
    H -.-> J[Recommended Price & Strategy]

    style B stroke-dasharray: 5 5
    style H stroke-dasharray: 5 5
    style I stroke-dasharray: 5 5
    style J stroke-dasharray: 5 5
```

*Solid lines represent implemented features. Dashed lines indicate planned features.*

### V1 — Quotation Management

Extract structured quotation information from customer communications,
verify the results through human review, and store them for future
retrieval and export.

### V2 — Automated Data Processing

Automatically extract and store quotation information from incoming
emails and attachments, reducing manual intervention.

### V3 — Intelligent Pricing Recommendations

Leverage historical quotations, customer purchase history, and
procurement costs to recommend pricing strategies with supporting
explanations. Sales and procurement data can be sourced from internal
or external databases.

## Technology Stack

| Component | Technology |
|---|---|
| Workflow Automation | [n8n](https://github.com/n8n-io/n8n) |
| AI & Data Extraction | [Google Gemini API](https://ai.google.dev/) |
| Database | [PostgreSQL](https://www.postgresql.org/) |
| Data Processing | JavaScript, SQL |
| User Interface | n8n Forms, HTML, CSS |
| Deployment | [Docker Compose](https://docs.docker.com/compose/) |

---

## Installation & Deployment

### 1. Prerequisites

- [Docker](https://docs.docker.com/get-docker/) with Docker Compose v2
- [Git](https://git-scm.com/)
- [Google Gemini API Key](https://aistudio.google.com/apikey)
- OpenSSL for generating credentials

> **Note:** This project has been tested on Ubuntu.
> The following commands are intended for Linux and macOS.
> Windows users may use Git Bash or WSL.

### 2. Clone the Repository

```bash
git clone https://github.com/Seveniscoding/quotation_assistant_n8n.git
cd quotation_assistant_n8n
```

### 3. Configure Environment Variables

Copy the environment configuration template.

```bash
cp .env.example .env
```

Open `.env` and set the following two values:

- `N8N_RUNNERS_AUTH_TOKEN` — Generate a random authentication token.
- `POSTGRES_PASSWORD` — Set your own database password.

You can generate a random token or password using:

```bash
openssl rand -hex 32
```

Copy the generated value into the corresponding field.
Use different values for each field.

All other settings can remain at their default values.
Adjust the timezone if necessary.

> Keep your `.env` file private. Never commit it to Git.

### 4. Start the Services

Start all services in the background.

```bash
docker compose up -d
```

Check the container status.

```bash
docker compose ps
```

The following services will be started automatically.

| Service | Description |
|---|---|
| n8n | Workflow automation platform |
| runners | External task execution |
| postgres | Quotation database |

PostgreSQL automatically executes `database/init.sql` when
initialising an empty data volume for the first time.

### 5. Access n8n

Open the following URL in your browser.

[http://localhost:5678](http://localhost:5678)

Create a local owner account during the initial setup.

### 6. Configure Credentials

Create the following two credentials in n8n.

#### Google Gemini API

Create a Google Gemini (PaLM) API credential.

| Parameter | Value |
|---|---|
| Host | https://generativelanguage.googleapis.com |
| API Key | Your Gemini API key |

#### PostgreSQL

Create a Postgres credential.

| Parameter | Value |
|---|---|
| Host | `postgres` |
| Port | `5432` |
| Database | Value of `POSTGRES_DB` |
| User | Value of `POSTGRES_USER` |
| Password | Value of `YOUR_POSTGRES_PASSWORD` |
| SSL | Disable |

> **Note:** The Database, User, and Password must match
> `POSTGRES_DB`, `POSTGRES_USER`, and `POSTGRES_PASSWORD`
> in your local `.env` file.
> 
Use `postgres` as the hostname for communication within the
Docker Compose network.

Save and test both credentials.

### 7. Import Workflows

Create a new workflow in n8n and select **Import JSON**
from the workflow menu.

Import each of the following files into a separate workflow.

| Workflow | File |
|---|---|
| Quotation Entry | `workflows/Quotation Entry.json` |
| Quotation Search | `workflows/Quotation Search.json` |

After importing:

1. Assign the Google Gemini credential to the AI nodes.
2. Assign the Postgres credential to all database nodes.
3. Publish the Quotation Search workflow.
4. Copy its production form URL.
5. Update the search page redirect URL in Quotation Entry.
6. Publish the Quotation Entry workflow.

Both workflows are now ready for use.

---

## Service Management

Run the following commands from the project directory.

| Operation | Command |
|---|---|
| Start services | `docker compose up -d` |
| Check service status | `docker compose ps` |
| Stop services | `docker compose stop` |
| Restart services | `docker compose restart` |
| View logs | `docker compose logs -f` |
| Remove containers | `docker compose down` |

Data is persisted using Docker volumes.

> Avoid running `docker compose down -v` unless you intend to
> permanently delete all locally stored workflows, credentials,
> and database records.

---

## Data Privacy

Quotation data is stored locally in PostgreSQL.
Customer information submitted for AI extraction is transmitted
to the Google Gemini API.

Ensure that you have permission to process any confidential
or personal information through external AI services.