import { IManager } from "../interfaces/IManager";
import { User } from "../entities/User";

export class UserManager implements IManager<User> {
  private users: User[] = [];

  add(user: User): void {
    this.users.push(user);
  }

  remove(username: string): void {
    this.users = this.users.filter(u => u.username !== username);
  }

  getAll(): User[] {
    return this.users;
  }

  getById(username: string): User | undefined {
    return this.users.find(u => u.username === username);
  }
}
