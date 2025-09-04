# Projektdokumentation: Server-Manager

## 1. Einleitung: Das Problem

In der heutigen IT-Landschaft ist die Verwaltung und Überwachung von Servern eine kritische Aufgabe. Systemadministratoren und DevOps-Teams müssen den Überblick über eine wachsende Anzahl von Servern behalten, deren Status überwachen, die Leistung analysieren und auf Probleme reagieren. Ohne ein geeignetes Werkzeug kann dieser Prozess manuell, zeitaufwändig und fehleranfällig sein.

Das Projekt "Server-Manager" adressiert dieses Problem, indem es eine einfache, erweiterbare und konsolenbasierte Anwendung zur Verwaltung und Überwachung von Servern bereitstellt. Die Anwendung ermöglicht es, Server zu registrieren, ihren Status zu verfolgen, Analysen durchzuführen und Berichte zu erstellen. Ziel ist es, einen zentralen Punkt für das Servermanagement zu schaffen und die Effizienz bei der Überwachung der Serverinfrastruktur zu steigern.

## 2. Architektur

Die Architektur des Server-Managers folgt einem sauberen, objektorientierten Design, das auf eine klare Trennung der Verantwortlichkeiten (Separation of Concerns) ausgelegt ist. Die Struktur ist in mehrere logische Schichten unterteilt, die jeweils spezifische Aufgaben erfüllen.

### Klassendiagramm

Ein detailliertes Klassendiagramm, das die Beziehungen zwischen den verschiedenen Komponenten visualisiert, befindet sich in der Datei `ClassDiagram.png` im Hauptverzeichnis des Projekts.

### Komponenten

Die Hauptkomponenten der Anwendung sind:

*   **Entities**: Repräsentieren die Kerndatenmodelle der Anwendung. Dies sind einfache Klassen ohne Geschäftslogik.
    *   `Server`: Stellt einen Server mit Eigenschaften wie Hostname, IP-Adresse, Betriebssystem und Status dar.
    *   `Service`: Stellt einen auf einem Server laufenden Dienst dar.
    *   `User`: Repräsentiert einen Benutzer des Systems.
    *   `LogEntry`: Stellt einen Log-Eintrag dar.

*   **Managers**: Sind für die Verwaltung der Entitäten zuständig. Sie implementieren das `IManager`-Interface und bieten grundlegende CRUD-ähnliche Operationen (hinzufügen, entfernen, abrufen).
    *   `ServerManager`: Verwaltet die Server-Instanzen.
    *   `ServiceManager`: Verwaltet die Service-Instanzen.
    *   `UserManager`: Verwaltet die Benutzer.
    *   `LogManager`: Verwaltet die Log-Einträge.

*   **Analysis**: Diese Komponenten sind für die Analyse der Server und anderer Entitäten zuständig. Sie implementieren das `IAnalyser`-Interface.
    *   `AbstractServerAnalyser`: Eine abstrakte Basisklasse für Server-Analysatoren.
    *   `PerformanceAnalyser`: Analysiert die Leistung eines Servers.
    *   `SecurityAnalyser`: Analysiert die Sicherheitseinstellungen eines Servers.
    *   `AvailabilityAnalyser`: Analysiert die Verfügbarkeit eines Servers.
    *   `LogAnalyser`: Analysiert die Log-Einträge eines Servers.

*   **Reporting**: Diese Komponenten sind für die Erstellung von Berichten in verschiedenen Formaten zuständig.
    *   `ReportGenerator`: Kann Berichte im HTML-, Konsolen- und (zukünftig) PDF-Format erstellen.
    *   `MonitoringDashboard`: Simuliert die Aktualisierung eines Monitoring-Dashboards.

*   **Interfaces**: Definieren die Verträge für die Kommunikation zwischen den Komponenten und fördern eine lose Kopplung.
    *   `IManager`: Definiert die Schnittstelle für die Manager-Klassen.
    *   `IAnalyser`: Definiert die Schnittstelle für die Analyse-Klassen.

*   **Persistence**: Verantwortlich für die Datenspeicherung und -wiederherstellung.
    *   `PersistenceManager`: Allgemeine Klasse zur Verwaltung der Persistenz.
    *   `BackupManager`: Verwaltet Backups.

## 3. Testbeschreibung

Für dieses Projekt wurde ein einfacher, aber effektiver Ansatz für das Testen gewählt. Die zentrale Testbeschreibung erfolgt über die `index.ts`-Datei im `src`-Verzeichnis.

Die `index.ts` dient als Einstiegspunkt der Anwendung und wird verwendet, um die Funktionalität der verschiedenen Komponenten zu demonstrieren und zu überprüfen. In dieser Datei werden:

1.  Instanzen der Manager-Klassen erstellt.
2.  Beispiel-Entitäten (wie `Server`) erzeugt und den Managern hinzugefügt.
3.  Analyse-Klassen instanziiert und auf die Entitäten angewendet.
4.  Die Ergebnisse der Analyse auf der Konsole ausgegeben.
5.  Der `ReportGenerator` verwendet, um einen zusammenfassenden Bericht aller Server zu erstellen und auf der Konsole auszugeben.

Dieser Ansatz ermöglicht es, das Zusammenspiel der Komponenten end-to-end zu testen und die korrekte Funktionsweise der Kernlogik schnell zu verifizieren. Für eine weiterführende Qualitätssicherung könnten dedizierte Unit-Test-Frameworks wie Jest oder Mocha integriert werden, um die einzelnen Klassen und Methoden isoliert zu testen.

## 4. Reflexion

Das Ziel des Projekts war es, eine grundlegende Anwendung zur Verwaltung und Überwachung von Servern zu erstellen. Dieses Ziel wurde erreicht. Die entwickelte Architektur ist modular und erweiterbar, was die zukünftige Wartung und das Hinzufügen neuer Funktionalitäten erleichtert.

**Was wurde gut umgesetzt?**

*   **Modellierung**: Die realen Konzepte (Server, Service, etc.) wurden erfolgreich in objektorientierte Entitäten (`Server.ts`, `Service.ts`) modelliert.
*   **Architektur**: Die klare Trennung in Schichten (Entities, Managers, Analysis, Reporting) sorgt für eine gute Struktur und Wartbarkeit.
*   **Typisierung**: Durch die Verwendung von TypeScript und strengen Typen (z.B. für `status` oder `severity`) wird die Codequalität erhöht und Fehler werden frühzeitig erkannt.
*   **Erweiterbarkeit**: Durch die Verwendung von Interfaces (`IManager`, `IAnalyser`) und abstrakten Klassen (`AbstractServerAnalyser`) ist das System leicht erweiterbar. Neue Manager oder Analysatoren können einfach hinzugefügt werden, ohne bestehenden Code zu verändern.

**Mögliche Verbesserungen:**

*   **Persistenz**: Aktuell werden die Daten nur im Speicher gehalten. Eine Implementierung des `PersistenceManager` zur Speicherung der Daten in einer Datei (z.B. JSON) oder einer Datenbank wäre ein sinnvoller nächster Schritt.
*   **Benutzerschnittstelle**: Die Anwendung ist rein konsolenbasiert. Eine interaktive Kommandozeile (CLI) oder eine einfache Weboberfläche würde die Benutzerfreundlichkeit erheblich verbessern.
*   **Automatisierte Tests**: Die Einführung eines Test-Frameworks würde die Qualitätssicherung professionalisieren und Regressionen verhindern.
*   **Asynchrone Operationen**: In einer realen Anwendung wären viele Operationen (z.B. das Abfragen eines Serverstatus) asynchron. Die Umstellung auf Promises oder async/await wäre notwendig.

Zusammenfassend lässt sich sagen, dass das Projekt "Server-Manager" eine solide Grundlage für ein Server-Management-Tool darstellt und die grundlegenden Anforderungen an die Modellierung, Architektur und Funktionalität erfüllt.
