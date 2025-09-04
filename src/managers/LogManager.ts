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
