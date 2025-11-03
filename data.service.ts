import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private data: string = 'Dados do serviço Angular';

  constructor() { }

  getData(): string {
    return this.data;
  }

  setData(newData: string): void {
    this.data = newData;
  }
}