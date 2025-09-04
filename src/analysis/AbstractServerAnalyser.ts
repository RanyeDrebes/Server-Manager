import { IAnalyser } from "../interfaces/IAnalyser";
import { Server } from "../entities/Server";

export abstract class AbstractServerAnalyser implements IAnalyser<Server> {
  abstract analyse(server: Server): string[];
}
