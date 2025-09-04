import { AbstractServerAnalyser } from "./AbstractServerAnalyser";
import { Server } from "../entities/Server";

export class SecurityAnalyser extends AbstractServerAnalyser {
  analyse(server: Server): string[] {
    if (server.os.includes("Windows")) {
      return [`Server ${server.hostname} might need additional security hardening.`];
    }
    return [`Server ${server.hostname} passed basic security checks.`];
  }
}
