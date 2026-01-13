---
layout: post
title: "GitLab CI/CD sicher pushen"
subtitle:  "mit CI_JOB_TOKEN` statt SSH oder PAT"
categories: [DevOps]
---
# {{ page.title }}
## {{ page.subtitle }}


![CI_JOB_Token](../../img/CI_JOB_Token.png)



Der Einsatz des `CI_JOB_TOKEN` ermöglicht es CI/CD-Jobs, sicher mit dem GitLab-Repository zu interagieren – ohne dass SSH-Schlüssel oder Personal Access Tokens (PATs) im Runner hinterlegt werden müssen. Dies reduziert die Angriffsfläche und vereinfacht das Handling im Team.

Alternativ wäre der Einsatz eines Projekt Access Tokens möglich, allerdings haben diese eine maximale Laufzeit von 1 Jahr und erfordern eine manuelle Erstellung und Verwaltung. Das `CI_JOB_TOKEN` hingegen wird automatisch für jeden Job erzeugt und nutzt die Rechte des Benutzers, der die Pipeline ausgelöst hat.

## Vorteile des `CI_JOB_TOKEN`

- Kein SSH-Key nötig
- Kein statischer PAT notwendig
- Der Token ist **job-spezifisch und temporär gültig**
- Der Push erfolgt **unter dem Benutzer**, der den Pipeline-Job gestartet hat

## Voraussetzungen für den Git Push via CI Job Token

### 1. Feature in GitLab aktivieren (falls nötig)

In der GitLab Community Edition oder älteren Versionen ist die `allow_push_repository_for_job_token`-Funktion unter Umständen nicht über das UI verfügbar. In diesem Fall muss sie manuell über die **Rails-Konsole** aktiviert werden:

```bash
# Zugriff auf GitLab Rails-Konsole
sudo gitlab-rails console

# Projekt anhand der ID laden (z. B. 42)
project = Project.find(42)

# Feature aktivieren
Feature.enable(:allow_push_repository_for_job_token, project)
```

> Hinweis: Dieses Feature steht erst ab GitLab 16.6 zur Verfügung. Dokumentation:  
> [https://docs.gitlab.com/ee/ci/jobs/ci_job_token.html#git-push-using-the-job-token](https://docs.gitlab.com/ee/ci/jobs/ci_job_token.html#git-push-using-the-job-token)

### 2. CI/CD Push explizit im Projekt erlauben

Im Zielprojekt muss unter `Settings → CI/CD → Job token permissions` die Push-Berechtigung für den CI-Job-Token manuell aktiviert werden:

![GitLab Job Token Push Berechtigung aktivieren](./screenshot_job_token_permissions.png)

Aktiviere die Checkbox:

> **Allow Git push requests to the repository**  
> CI/CD job token can be used to authenticate a Git push to this repository, using the permissions of the user that started the job.

### 3. Pipeline-Beispiel zum Testen

Folgendes Beispiel demonstriert den Push eines neuen Logeintrags zurück in denselben Branch des Repositories – rein über `CI_JOB_TOKEN`.

```yaml
push_test:
  stage: deploy
  image: alpine:latest
  script:
    - apk add --no-cache git
    - git config --global user.email "ci-bot@ciss.local"
    - git config --global user.name "CI Bot"
    - git clone --branch "$CI_COMMIT_REF_NAME" --single-branch https://gitlab-ci-token:${CI_JOB_TOKEN}@gitlab.example.com/group/project.git repo
    - cd repo
    - echo "Update from CI on $(date)" >> .ci_push.log
    - git add .ci_push.log
    - git commit -m "Automated CI push"
    - git push origin HEAD:$CI_COMMIT_REF_NAME
```

> Wichtig: Der Benutzer, der die Pipeline auslöst, benötigt mindestens **Developer-Rechte** im Zielprojekt.

### 4. Alternative: Projekt Access Token

Falls das Feature nicht zur Verfügung steht, kann ein **Projekt Access Token** verwendet werden:

- Wird unter `Settings → Access Tokens` im Zielprojekt erstellt
- Erfordert explizite `write_repository`-Berechtigung
- **Maximale Laufzeit: 1 Jahr**
- Sollte als **geschützte CI/CD-Variable** (`$PROJECT_PUSH_TOKEN`) hinterlegt werden

Beispiel für die Nutzung:

```bash
git clone https://$PROJECT_PUSH_TOKEN@gitlab.example.com/group/project.git
```

## Fazit

Der Git-Push via `CI_JOB_TOKEN` ist eine sichere, automatisierbare und wartungsarme Lösung für viele CI/CD-Workflows. Im Gegensatz zu PATs oder SSH-Schlüsseln entfällt der manuelle Verwaltungsaufwand. Die Rechtevergabe bleibt granular, und der Zugang erlischt automatisch nach Jobende.
