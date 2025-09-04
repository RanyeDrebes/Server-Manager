export interface IManager<T> {
  add(item: T): void;
  remove(id: string): void;
  getAll(): T[];
  getById(id: string): T | undefined;
}
