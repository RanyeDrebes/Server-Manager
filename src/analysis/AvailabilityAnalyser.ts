import { AbstractServerAnalyser } from "./AbstractServerAnalyser";
import { Server } from "../entities/Server";

export class AvailabilityAnalyser extends AbstractServerAnalyser {
  analyse(server: Server): string[] {
    return server.status === "online"
      ? [`Server ${server.hostname} is available.`]
      : [`Server ${server.hostname} is not available.`];
  }
}
