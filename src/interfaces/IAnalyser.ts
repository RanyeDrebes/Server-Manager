export interface IAnalyser<T> {
  analyse(item: T): string[];
}
