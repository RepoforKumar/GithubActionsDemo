# GitHub Actions CI Demo

A small, hands-on example of using **GitHub Actions** to automatically validate and execute a Bash script on a GitHub-hosted Linux runner.

This repository is intentionally focused on the fundamentals of GitHub Actions rather than a full application build pipeline.

## What this demonstrates

- Workflow triggers for pushes, pull requests, and manual runs.
- GitHub-hosted `ubuntu-latest` runners.
- Checking out repository source code.
- Running shell syntax validation with `bash -n`.
- Static analysis with ShellCheck.
- Executing a shell script in the runner environment.
- Saving command output as a workflow artifact.
- Read-only workflow permissions and concurrency control.

## Workflow overview

```mermaid
flowchart TD
    A[Push / Pull Request / Manual Trigger] --> B[GitHub-hosted Ubuntu Runner]
    B --> C[Checkout Repository]
    C --> D[Install ShellCheck]
    D --> E[Validate Bash Syntax]
    E --> F[Run ShellCheck]
    F --> G[Execute hello.sh]
    G --> H[Save Output]
    H --> I[Upload Workflow Artifact]
```

## Repository structure

```text
.
├── .github/
│   └── workflows/
│       └── main.yml
├── scripts/
│   └── hello.sh
└── README.md
```

## Run locally

Prerequisites: Bash and ShellCheck.

Linux:

```bash
sudo apt-get update
sudo apt-get install --yes shellcheck
bash -n scripts/hello.sh
shellcheck scripts/hello.sh
bash scripts/hello.sh
```

macOS with Homebrew:

```bash
brew install shellcheck
bash -n scripts/hello.sh
shellcheck scripts/hello.sh
bash scripts/hello.sh
```

Windows users can run the script from Git Bash or WSL with Bash and ShellCheck installed.

## Run with GitHub Actions

1. Push a change to `main`, open a pull request targeting `main`, or open the **Actions** tab.
2. Select **GitHub Actions CI Demo**.
3. Choose **Run workflow** for a manual execution.
4. Open the workflow run and inspect the validation and execution steps.
5. Open the run's **Artifacts** section and download `github-actions-demo-output`.

The workflow runs on GitHub-hosted infrastructure. It does not deploy an application or require AWS credentials or repository secrets.

## Workflow details

The workflow is defined in [`.github/workflows/main.yml`](.github/workflows/main.yml).

| Step | Purpose |
|---|---|
| Checkout | Makes repository files available to the runner |
| Install ShellCheck | Installs the shell linter |
| Bash syntax check | Detects shell syntax errors |
| ShellCheck | Flags common shell scripting issues |
| Execute script | Runs the example and captures output |
| Upload artifact | Stores output for inspection for seven days |

## Troubleshooting

- **Workflow does not start:** Check that the changed files match the configured path filters and the target branch is `main`.
- **Permission denied locally:** Run the script with `bash scripts/hello.sh`, or make it executable with `chmod +x scripts/hello.sh`.
- **ShellCheck fails:** Review the reported file and line, correct the script, and push the change again.
- **Artifact is missing:** Confirm that the script step succeeded and that the upload-artifact step completed.

## Scope

This is a learning/demo repository for GitHub Actions and shell validation. A green workflow confirms that the configured checks passed on the GitHub-hosted runner; it does not represent application deployment or production infrastructure validation.
