export class LogEntry {
  constructor(
    public timestamp: Date,
    public message: string,
    public severity: "info" | "warning" | "error",
    public serverId: string
  ) {}
}
