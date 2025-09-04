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
