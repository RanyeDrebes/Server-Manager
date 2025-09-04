export class Server {
  constructor(
    public id: string,
    public hostname: string,
    public ip: string,
    public os: string,
    public status: "online" | "offline" | "maintenance"
  ) {}
}
