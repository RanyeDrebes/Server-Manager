import { IManager } from "../interfaces/IManager";
import { Server } from "../entities/Server";

export class ServerManager implements IManager<Server> {
  private servers: Server[] = [];

  add(server: Server): void {
    this.servers.push(server);
  }

  remove(id: string): void {
    this.servers = this.servers.filter(s => s.id !== id);
  }

  getAll(): Server[] {
    return this.servers;
  }

  getById(id: string): Server | undefined {
    return this.servers.find(s => s.id === id);
  }
}
