export class Service {
  constructor(
    public id: string,
    public name: string,
    public type: "Web" | "DB" | "Cache" | "Queue",
    public status: "running" | "stopped" | "error"
  ) {}
}
