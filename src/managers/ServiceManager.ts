import { IManager } from "../interfaces/IManager";
import { Service } from "../entities/Service";

export class ServiceManager implements IManager<Service> {
  private services: Service[] = [];

  add(service: Service): void {
    this.services.push(service);
  }

  remove(id: string): void {
    this.services = this.services.filter(s => s.id !== id);
  }

  getAll(): Service[] {
    return this.services;
  }

  getById(id: string): Service | undefined {
    return this.services.find(s => s.id === id);
  }
}
