#!/bin/bash

# Basisordner
mkdir -p src/{interfaces,entities,managers,analysis,warnings,persistence,reporting}

#####################
# Interfaces
#####################

cat << 'EOF' > src/interfaces/IManager.ts
export interface IManager<T> {
  add(item: T): void;
  remove(id: string): void;
  getAll(): T[];
  getById(id: string): T | undefined;
}
EOF

cat << 'EOF' > src/interfaces/IAnalyser.ts
export interface IAnalyser<T> {
  analyse(item: T): string[];
}
EOF

#####################
# Entities
#####################

cat << 'EOF' > src/entities/Server.ts
export class Server {
  constructor(
    public id: string,
    public hostname: string,
    public ip: string,
    public os: string,
    public status: "online" | "offline" | "maintenance"
  ) {}
}
EOF

cat << 'EOF' > src/entities/Service.ts
export class Service {
  constructor(
    public id: string,
    public name: string,
    public type: "Web" | "DB" | "Cache" | "Queue",
    public status: "running" | "stopped" | "error"
  ) {}
}
EOF

cat << 'EOF' > src/entities/User.ts
export class User {
  constructor(
    public username: string,
    public role: "Admin" | "DevOps" | "Viewer"
  ) {}
}
EOF

cat << 'EOF' > src/entities/LogEntry.ts
export class LogEntry {
  constructor(
    public timestamp: Date,
    public message: string,
    public severity: "info" | "warning" | "error",
    public serverId: string
  ) {}
}
EOF

#####################
# Managers
#####################

cat << 'EOF' > src/managers/ServerManager.ts
import { IManager } from "../interfaces/IManager";
import { Server } from "../entities/Server";

export class ServerManager implements IManager<Server> {
  private servers: Server[] = [];

  add(server: Server): void {
    this.servers.push(server);
  }

  remove(id: string): void {
    this.servers = this.servers.filter(s => s.id !== id);
  }

  getAll(): Server[] {
    return this.servers;
  }

  getById(id: string): Server | undefined {
    return this.servers.find(s => s.id === id);
  }
}
EOF

cat << 'EOF' > src/managers/ServiceManager.ts
import { IManager } from "../interfaces/IManager";
import { Service } from "../entities/Service";

export class ServiceManager implements IManager<Service> {
  private services: Service[] = [];

  add(service: Service): void {
    this.services.push(service);
  }

  remove(id: string): void {
    this.services = this.services.filter(s => s.id !== id);
  }

  getAll(): Service[] {
    return this.services;
  }

  getById(id: string): Service | undefined {
    return this.services.find(s => s.id === id);
  }
}
EOF

cat << 'EOF' > src/managers/UserManager.ts
import { IManager } from "../interfaces/IManager";
import { User } from "../entities/User";

export class UserManager implements IManager<User> {
  private users: User[] = [];

  add(user: User): void {
    this.users.push(user);
  }

  remove(username: string): void {
    this.users = this.users.filter(u => u.username !== username);
  }

  getAll(): User[] {
    return this.users;
  }

  getById(username: string): User | undefined {
    return this.users.find(u => u.username === username);
  }
}
EOF

cat << 'EOF' > src/managers/LogManager.ts
import { IManager } from "../interfaces/IManager";
import { LogEntry } from "../entities/LogEntry";

export class LogManager implements IManager<LogEntry> {
  private logs: LogEntry[] = [];

  add(log: LogEntry): void {
    this.logs.push(log);
  }

  remove(id: string): void {
    this.logs = this.logs.filter(l => l.serverId !== id);
  }

  getAll(): LogEntry[] {
    return this.logs;
  }

  getById(serverId: string): LogEntry | undefined {
    return this.logs.find(l => l.serverId === serverId);
  }
}
EOF

#####################
# Analysis
#####################

cat << 'EOF' > src/analysis/AbstractServerAnalyser.ts
import { IAnalyser } from "../interfaces/IAnalyser";
import { Server } from "../entities/Server";

export abstract class AbstractServerAnalyser implements IAnalyser<Server> {
  abstract analyse(server: Server): string[];
}
EOF

cat << 'EOF' > src/analysis/PerformanceAnalyser.ts
import { AbstractServerAnalyser } from "./AbstractServerAnalyser";
import { Server } from "../entities/Server";

export class PerformanceAnalyser extends AbstractServerAnalyser {
  analyse(server: Server): string[] {
    if (server.status === "offline") {
      return [`Server ${server.hostname} is offline, cannot measure performance.`];
    }
    return [`Performance on server ${server.hostname} is within normal range.`];
  }
}
EOF

cat << 'EOF' > src/analysis/SecurityAnalyser.ts
import { AbstractServerAnalyser } from "./AbstractServerAnalyser";
import { Server } from "../entities/Server";

export class SecurityAnalyser extends AbstractServerAnalyser {
  analyse(server: Server): string[] {
    if (server.os.includes("Windows")) {
      return [`Server ${server.hostname} might need additional security hardening.`];
    }
    return [`Server ${server.hostname} passed basic security checks.`];
  }
}
EOF

cat << 'EOF' > src/analysis/AvailabilityAnalyser.ts
import { AbstractServerAnalyser } from "./AbstractServerAnalyser";
import { Server } from "../entities/Server";

export class AvailabilityAnalyser extends AbstractServerAnalyser {
  analyse(server: Server): string[] {
    return server.status === "online"
      ? [`Server ${server.hostname} is available.`]
      : [`Server ${server.hostname} is not available.`];
  }
}
EOF

cat << 'EOF' > src/analysis/LogAnalyser.ts
import { IAnalyser } from "../interfaces/IAnalyser";
import { LogEntry } from "../entities/LogEntry";

export class LogAnalyser implements IAnalyser<LogEntry> {
  analyse(log: LogEntry): string[] {
    if (log.severity === "error") {
      return [`Critical log on server ${log.serverId}: ${log.message}`];
    }
    return [`Log entry from server ${log.serverId}: ${log.message}`];
  }
}
EOF

#####################
# Warnings
#####################

cat << 'EOF' > src/warnings/ServerWarning.ts
import { Server } from "../entities/Server";

export class ServerWarning {
  constructor(
    public server: Server,
    public severity: "low" | "medium" | "high",
    public description: string
  ) {}

  notify(): void {
    console.log(`[${this.severity.toUpperCase()}] ${this.description}`);
  }
}
EOF

cat << 'EOF' > src/warnings/ServiceWarning.ts
import { Service } from "../entities/Service";

export class ServiceWarning {
  constructor(
    public service: Service,
    public severity: "low" | "medium" | "high",
    public description: string
  ) {}

  escalate(): void {
    console.log(`Escalation for service ${this.service.name}: ${this.description}`);
  }
}
EOF

cat << 'EOF' > src/warnings/SecurityWarning.ts
import { Server } from "../entities/Server";

export class SecurityWarning {
  constructor(
    public server: Server,
    public issueType: string,
    public prio: "low" | "medium" | "high"
  ) {}

  report(): void {
    console.log(`[SECURITY-${this.prio.toUpperCase()}] ${this.issueType} on ${this.server.hostname}`);
  }
}
EOF

#####################
# Persistence
#####################

cat << 'EOF' > src/persistence/PersistenceManager.ts
import { Server } from "../entities/Server";

export class PersistenceManager {
  private database: Map<string, Server> = new Map();

  readServersDB(): Server[] {
    return Array.from(this.database.values());
  }

  writeServersDB(servers: Server[]): void {
    servers.forEach(s => this.database.set(s.id, s));
  }

  archiveLogs(): void {
    console.log("Logs archived successfully.");
  }
}
EOF

cat << 'EOF' > src/persistence/BackupManager.ts
export class BackupManager {
  createBackup(): void {
    console.log("Backup created successfully.");
  }

  restoreBackup(): void {
    console.log("Backup restored successfully.");
  }
}
EOF

#####################
# Reporting
#####################

cat << 'EOF' > src/reporting/ReportGenerator.ts
import { Server } from "../entities/Server";

export class ReportGenerator {
  toHtml(servers: Server[]): string {
    return `
      <html>
        <head><title>Server Report</title></head>
        <body>
          <h1>Server Status Report</h1>
          <ul>
            ${servers.map(s => `<li>${s.hostname} (${s.status})</li>`).join("")}
          </ul>
        </body>
      </html>
    `;
  }

  toPdf(servers: Server[]): void {
    console.log("PDF generation not implemented yet.");
  }

  toDashboard(servers: Server[]): void {
    console.log("Dashboard updated with server statuses.");
  }
}
EOF

cat << 'EOF' > src/reporting/MonitoringDashboard.ts
import { Server } from "../entities/Server";

export class MonitoringDashboard {
  show(servers: Server[]): void {
    console.table(
      servers.map(s => ({
        Hostname: s.hostname,
        Status: s.status,
        OS: s.os
      }))
    );
  }
}
EOF

#####################
# Entry Point
#####################

cat << 'EOF' > src/index.ts
import { Server } from "./entities/Server";
import { ServerManager } from "./managers/ServerManager";
import { PerformanceAnalyser } from "./analysis/PerformanceAnalyser";
import { ReportGenerator } from "./reporting/ReportGenerator";

const serverManager = new ServerManager();
const server1 = new Server("1", "web01", "192.168.1.10", "Linux", "online");
const server2 = new Server("2", "db01", "192.168.1.11", "Windows", "offline");

serverManager.add(server1);
serverManager.add(server2);

// Analyse
const analyser = new PerformanceAnalyser();
console.log(analyser.analyse(server1));
console.log(analyser.analyse(server2));

// Report
const reportGenerator = new ReportGenerator();
console.log(reportGenerator.toHtml(serverManager.getAll()));
EOF

echo "Projektstruktur und Dateien mit Inhalt wurden erstellt!"
