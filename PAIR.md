# Work Distribution

## Homework 3

### Data Collection
- Ofir collected and validated the snapshots dated 17 and 19 November 2026.
- Dror collected and validated the snapshots dated 18 and 20 November 2026.
- All snapshots were committed and uploaded through Ofir's environment and GitHub account. This record clarifies the contributors where commit messages name Ofir.

### SOURCE.md
Responsibility for reviewing and completing the sections:
- Ofir: Sections 2–4 — collected information and limitations, dataset schema and units, and field-selection rationale.
- Dror: Sections 1, 5, and 6 — source details and usage restrictions, field mapping, and storage estimates.

### AI Assistance
ChatGPT assisted with collection commands, troubleshooting, and organizing and wording the information in SOURCE.md. The team executed the commands and checked the outputs.

## Homework 4

### Automatic Data Collection

- **Dror:** Developed and tested `bin/collect.sh`, troubleshot execution errors, and verified that the script saves JSON files in the correct directory.
- **Ofir:** Reviewed the collected data and checked its consistency with the data schema and project requirements.
- **Both:** Reviewed the final results and ensured that the project documentation was consistent with the implementation.

### AI Assistance

ChatGPT was used to explain commands, guide the implementation process, and help troubleshoot errors. The team performed the steps, executed the commands, and checked the results.

The AI prompts and descriptions of how ChatGPT was used for Homework 3 and Homework 4 are documented in `AI_PROMPTS.md`.
## Homework 5

### Server Deployment and Scheduled Data Collection

- **Dror:** Transferred the project to the course server using `rsync`, connected using SSH, tested `bin/collect.sh` on the server, and configured automatic data collection using cron.
- **Ofir:** Responsible for reviewing the automatically collected data and checking that the collection frequency and file structure meet the project requirements.
- **Both:** Responsible for reviewing the project documentation and verifying the final results before submission.

### AI Assistance

ChatGPT was used to explain the commands, guide the server deployment and cron configuration, and help troubleshoot connection issues.

The AI prompts and descriptions of how ChatGPT was used for Homework 5 are documented in `AI_PROMPTS.md`.

## Homework 6
### Making collect.sh More Robust
- **Ofir:** Rewrote `bin/collect.sh` for robustness: added `--retry`, `--retry-delay`, `--max-time` and a project `--user-agent` to every curl request; added the HTTP 200 response-code check; added the validation step (non-empty, valid JSON, expected fields) before moving files into `raw/` with `mv`. Tested the script locally, updated `SOURCE.md`, `PAIR.md` and `AI_PROMPTS.md`, and pushed the changes to GitHub.
- **Dror:** Updated the script on the course server so the scheduled collection uses the new version.
## Homework 7
- **Ofir:** Led the implementation of Homework 7, developed `normalise.sh` and `gaps.sh`, performed local testing, verified the CSV schema and row count, and tested reproducibility using SHA-256 checksums. Updated the normalization script to handle invalid snapshots, maintained the project documentation (`SOURCE.md`, `PAIR.md` and `AI_PROMPTS.md`), and committed and pushed the changes to GitHub.
- **Dror:** Verified the cron configuration, tested both scripts on the course server, identified the invalid JSON snapshot, and validated the corrected normalization script against the server dataset.

### AI Assistance
ChatGPT assisted with script development, command explanations, troubleshooting and reviewing the test results.

## Homework 8

- **Dror:** Led the analysis stage, developed `analyse.sh`
  with ChatGPT assistance, tested the script on the course
  server, and documented the AI usage.

- **Ofir:** Tested the analysis script locally, reviewed
  the generated `findings.csv` file, and checked that
  the results addressed the research question.

## Homework 9 - Docker

Ofir and Dror worked together on the Docker implementation,
dependency identification, configuration and testing.
Ofir took the leading role and completed the larger share
of the work. Both team members participated in the process.
