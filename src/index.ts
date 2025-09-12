import { Server } from "./entities/Server";
import { ServerManager } from "./managers/ServerManager";
import { PerformanceAnalyser } from "./analysis/PerformanceAnalyser";
import { ReportGenerator } from "./reporting/ReportGenerator";

const serverManager = new ServerManager();
const server1 = new Server("1", "web01", "192.168.1.10", "Linux", "online");
const server2 = new Server("2", "db01", "192.168.1.11", "Windows", "offline");
const server3 = new Server("3", "db02", "192.168.1.12", "Windows", "offline");

serverManager.add(server1);
serverManager.add(server2);
serverManager.add(server3);

// Analyse
const analyser = new PerformanceAnalyser();
console.log(analyser.analyse(server1));
console.log(analyser.analyse(server2));
console.log(analyser.analyse(server3));

// Report
const reportGenerator = new ReportGenerator();
reportGenerator.toConsole(serverManager.getAll());
