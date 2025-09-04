export class User {
  constructor(
    public username: string,
    public role: "Admin" | "DevOps" | "Viewer"
  ) {}
}
