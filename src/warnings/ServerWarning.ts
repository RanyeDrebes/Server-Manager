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
