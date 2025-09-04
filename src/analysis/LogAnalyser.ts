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
