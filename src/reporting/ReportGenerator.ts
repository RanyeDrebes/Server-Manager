import { Server } from "../entities/Server";

export class ReportGenerator {
  toHtml(servers: Server[]): string {
    return `
      <html>
        <head><title>Server Report</title></head>
        <body>
          <h1>Server Status Report</h1>
          <ul>
            ${servers.map(s => `<li>${s.hostname} (${s.status})</li>`).join("")}
          </ul>
        </body>
      </html>
    `;
  }

  toPdf(servers: Server[]): void {
    console.log("PDF generation not implemented yet.");
  }

  toDashboard(servers: Server[]): void {
    console.log("Dashboard updated with server statuses.");
  }

  toConsole(servers: Server[]): void {
    servers.forEach(s => {
      console.log(`Server: ${s.hostname}, Status: ${s.status}`);
    });
  }
}
