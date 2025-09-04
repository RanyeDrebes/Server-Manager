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
