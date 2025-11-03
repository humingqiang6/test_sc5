import { Component } from '@angular/core';
import { DataService } from './data.service';

@Component({
  selector: 'app-my-component',
  template: `
    <div>
      <h2>Meu Componente Angular</h2>
      <p>{{ data }}</p>
      <button (click)="loadData()">Carregar Dados</button>
    </div>
  `,
  styles: [`
    div {
      padding: 20px;
      border: 1px solid #ccc;
      margin: 10px;
    }
    
    button {
      padding: 10px 15px;
      background-color: #007bff;
      color: white;
      border: none;
      cursor: pointer;
    }
  `]
})
export class MyComponent {
  data: string = 'Dados iniciais';

  constructor(private dataService: DataService) {}

  loadData() {
    this.data = this.dataService.getData();
  }
}