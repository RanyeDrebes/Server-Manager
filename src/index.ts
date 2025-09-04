import { Server } from "./entities/Server";
import { ServerManager } from "./managers/ServerManager";
import { PerformanceAnalyser } from "./analysis/PerformanceAnalyser";
import { ReportGenerator } from "./reporting/ReportGenerator";

const serverManager = new ServerManager();
const server1 = new Server("1", "web01", "192.168.1.10", "Linux", "online");
const server2 = new Server("2", "db01", "192.168.1.11", "Windows", "offline");

serverManager.add(server1);
serverManager.add(server2);

// Analyse
const analyser = new PerformanceAnalyser();
console.log(analyser.analyse(server1));
console.log(analyser.analyse(server2));

// Report
const reportGenerator = new ReportGenerator();
console.log(reportGenerator.toConsole(serverManager.getAll()));
