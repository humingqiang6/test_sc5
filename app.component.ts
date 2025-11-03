import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  template: `
    <div>
      <h1>Aplicação Angular</h1>
      <app-my-component></app-my-component>
    </div>
  `,
  styles: [`
    div {
      font-family: Arial, sans-serif;
      text-align: center;
      margin: 20px;
    }
    
    h1 {
      color: #333;
    }
  `]
})
export class AppComponent {
  title = 'angular-app';
}