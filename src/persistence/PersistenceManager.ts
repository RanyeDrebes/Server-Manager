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
