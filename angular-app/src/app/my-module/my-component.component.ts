import { Component } from '@angular/core';

@Component({
  selector: 'app-my-component',
  template: `
    <div>
      <h2>Meu Componente Angular</h2>
      <p>{{ message }}</p>
      <button (click)="updateMessage()">Clique-me</button>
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
export class MyComponentComponent {
  message = 'Olá, este é o meu componente Angular!';

  updateMessage() {
    this.message = 'Mensagem atualizada após o clique!';
  }
}