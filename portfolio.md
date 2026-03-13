---
layout: page
title: Portfolio
permalink: /portfolio/
---

<div class="bg-white">
  <div class="max-w-4xl mx-auto px-8 py-20">
    <a href="/" class="text-sm underline mb-8 inline-block">← Zurück</a>

    <h1 class="text-3xl mb-4">Portfolio</h1>
    <p class="text-lg text-gray-700 leading-relaxed mb-16">
      Ausgewählte Projekte aus Cloud-Architektur, Platform Engineering und FinOps.
      Fokus auf technische Substanz und wirtschaftliche Steuerbarkeit.
    </p>

    <div class="space-y-16">
      <article class="border-t border-gray-300 pt-10">
        <div class="text-xs uppercase tracking-wide text-gray-500 mb-2">Fundament</div>
        <h2 class="text-xl mb-6">Terraform Landing Zone für AWS Multi-Account</h2>
        <div class="space-y-6 text-gray-700 leading-relaxed">
          <div>
            <div class="text-sm mb-2">Ausgangssituation</div>
            <p>Mittelständisches Softwareunternehmen mit gewachsener AWS-Struktur ohne zentrale Governance. Verschiedene Teams mit unterschiedlichen Account-Strategien, inkonsistente Security Baseline, manuelle Prozesse.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Lösung</div>
            <p>Design und Implementierung einer Terraform-basierten Landing Zone mit AWS Organizations, zentraler IAM-Strategie, automatisierter Account-Provisionierung und Security Baseline. Schrittweise Migration bestehender Workloads.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Ergebnis</div>
            <p>Reproduzierbare Account-Struktur, zentrale Security-Policies, reduzierter manueller Aufwand für neue Umgebungen.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Technologie</div>
            <p class="text-xs text-gray-500">Terraform · AWS Organizations · AWS Control Tower · IAM Identity Center · AWS Config</p>
          </div>
        </div>
      </article>

      <article class="border-t border-gray-300 pt-10">
        <div class="text-xs uppercase tracking-wide text-gray-500 mb-2">Delivery</div>
        <h2 class="text-xl mb-6">CI/CD Promotion-Modell für regulierte Umgebung</h2>
        <div class="space-y-6 text-gray-700 leading-relaxed">
          <div>
            <div class="text-sm mb-2">Ausgangssituation</div>
            <p>Finanzdienstleister mit Compliance-Anforderungen an Deployment-Prozesse. Manuelle Freigabeschritte, fehlende Nachvollziehbarkeit, lange Release-Zyklen.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Lösung</div>
            <p>Strukturiertes Promotion-Modell mit automatisierten Gates zwischen Environments. Policy-as-Code-Integration, automatische Compliance-Checks, reproduzierbare Deployment-Artefakte.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Ergebnis</div>
            <p>Nachvollziehbare Deployments, reduzierte Freigabezeiten, Compliance-konforme Dokumentation.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Technologie</div>
            <p class="text-xs text-gray-500">GitLab CI · Terraform · Open Policy Agent · AWS CodeArtifact</p>
          </div>
        </div>
      </article>

      <article class="border-t border-gray-300 pt-10">
        <div class="text-xs uppercase tracking-wide text-gray-500 mb-2">Delivery</div>
        <h2 class="text-xl mb-6">GitOps-Plattform mit Argo CD</h2>
        <div class="space-y-6 text-gray-700 leading-relaxed">
          <div>
            <div class="text-sm mb-2">Ausgangssituation</div>
            <p>E-Commerce-Plattform mit Kubernetes-basierten Microservices. Inkonsistente Deployment-Prozesse, manuelle kubectl-Operationen, fehlende Transparenz über Cluster-Zustand.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Lösung</div>
            <p>GitOps-Implementierung mit Argo CD als zentraler Deployment-Engine. Git als Single Source of Truth, automatisierte Sync-Strategien, Drift Detection und Self-Healing.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Ergebnis</div>
            <p>Deklarative Deployments, automatische Drift-Korrektur, verbesserte Transparenz über Cluster-Zustand.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Technologie</div>
            <p class="text-xs text-gray-500">Argo CD · Kubernetes · Helm · Kustomize · GitHub Actions</p>
          </div>
        </div>
      </article>

      <article class="border-t border-gray-300 pt-10">
        <div class="text-xs uppercase tracking-wide text-gray-500 mb-2">Betrieb</div>
        <h2 class="text-xl mb-6">Kubernetes Observability Stack</h2>
        <div class="space-y-6 text-gray-700 leading-relaxed">
          <div>
            <div class="text-sm mb-2">Ausgangssituation</div>
            <p>SaaS-Anbieter mit produktiven Kubernetes-Clustern ohne strukturiertes Monitoring. Reaktives Incident-Management, fehlende Metrics für Capacity Planning.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Lösung</div>
            <p>Design und Rollout eines integrierten Observability-Stacks. Prometheus für Metrics, Loki für Logs, Tempo für Traces. Einheitliche Dashboards, Alert-Strategie und Runbooks.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Ergebnis</div>
            <p>Proaktives Monitoring, strukturierte Alert-Eskalation, Grundlage für Capacity Planning.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Technologie</div>
            <p class="text-xs text-gray-500">Prometheus · Grafana · Loki · Tempo · Kubernetes · Helm</p>
          </div>
        </div>
      </article>

      <article class="border-t border-gray-300 pt-10">
        <div class="text-xs uppercase tracking-wide text-gray-500 mb-2">Kostensteuerung</div>
        <h2 class="text-xl mb-6">AWS FinOps Dashboard</h2>
        <div class="space-y-6 text-gray-700 leading-relaxed">
          <div>
            <div class="text-sm mb-2">Ausgangssituation</div>
            <p>Wachsendes SaaS-Unternehmen ohne Transparenz über Cloud-Kosten. Finance fordert Team-basierte Allokation, Engineering hat keine Datengrundlage.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Lösung</div>
            <p>FinOps-Plattform mit Tag-basierter Kostenallokation, automatisiertem Reporting und Anomaly Detection. Integration in Engineering-Workflows, Forecasting-Modelle.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Ergebnis</div>
            <p>Team-basierte Kostentransparenz, automatisierte Berichte, Grundlage für Budget-Planung.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Technologie</div>
            <p class="text-xs text-gray-500">AWS Cost Explorer · Amazon Athena · Amazon QuickSight · Lambda · S3</p>
          </div>
        </div>
      </article>

      <article class="border-t border-gray-300 pt-10">
        <div class="text-xs uppercase tracking-wide text-gray-500 mb-2">Kostensteuerung</div>
        <h2 class="text-xl mb-6">Kostenbewusstes Amazon EKS Design</h2>
        <div class="space-y-6 text-gray-700 leading-relaxed">
          <div>
            <div class="text-sm mb-2">Ausgangssituation</div>
            <p>Produktunternehmen mit steigenden Kubernetes-Kosten. Over-Provisioning, ineffiziente Ressourcen-Nutzung, keine Spot-Integration.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Lösung</div>
            <p>Re-Design der EKS-Architektur mit Karpenter für intelligentes Autoscaling, Spot-Instance-Integration, Resource Quotas und Right-Sizing-Empfehlungen.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Ergebnis</div>
            <p>40% Reduktion der Compute-Kosten, verbesserte Ressourcen-Auslastung, stabile Performance.</p>
          </div>
          <div>
            <div class="text-sm mb-2">Technologie</div>
            <p class="text-xs text-gray-500">Amazon EKS · Karpenter · Spot Instances · Prometheus · Vertical Pod Autoscaler</p>
          </div>
        </div>
      </article>
    </div>
  </div>
</div>
