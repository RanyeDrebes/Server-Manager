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
