import { AbstractServerAnalyser } from "./AbstractServerAnalyser";
import { Server } from "../entities/Server";

export class PerformanceAnalyser extends AbstractServerAnalyser {
  analyse(server: Server): string[] {
    if (server.status === "offline") {
      return [`Server ${server.hostname} is offline, cannot measure performance.`];
    }
    return [`Performance on server ${server.hostname} is within normal range.`];
  }
}
