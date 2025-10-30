import { Component, OnInit } from '@angular/core';
import { MyServiceService, UserData } from './my-module/my-service.service';

@Component({
  selector: 'app-root',
  template: `
    <div>
      <h1>Aplicação Angular com Módulo Personalizado</h1>
      <app-my-component></app-my-component>
      
      <div>
        <h2>Lista de Usuários do Serviço</h2>
        <ul>
          <li *ngFor="let user of users">
            {{ user.id }} - {{ user.name }} ({{ user.email }})
          </li>
        </ul>
      </div>
      
      <div>
        <h2>Adicionar Novo Usuário</h2>
        <input #nameInput placeholder="Nome" />
        <input #emailInput placeholder="Email" />
        <button (click)="addUser(nameInput.value, emailInput.value)">Adicionar</button>
      </div>
    </div>
  `,
  styles: [`
    div {
      padding: 20px;
    }
    h1 {
      color: #333;
    }
    h2 {
      color: #007bff;
      margin-top: 20px;
    }
    ul {
      list-style-type: none;
      padding: 0;
    }
    li {
      background-color: #f8f9fa;
      margin: 5px 0;
      padding: 10px;
      border-radius: 4px;
      border-left: 4px solid #007bff;
    }
    input {
      padding: 8px;
      margin: 5px;
      border: 1px solid #ddd;
      border-radius: 4px;
    }
    button {
      padding: 8px 15px;
      background-color: #28a745;
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }
  `]
})
export class AppComponent implements OnInit {
  title = 'angular-app';
  users: UserData[] = [];

  constructor(private myService: MyServiceService) {}

  ngOnInit() {
    this.loadUsers();
  }

  loadUsers() {
    this.myService.getUsers().subscribe(data => {
      this.users = data;
    });
  }

  addUser(name: string, email: string) {
    if (name && email) {
      const newUser: UserData = {
        id: this.users.length + 1,
        name: name,
        email: email
      };
      this.myService.addUser(newUser);
      this.loadUsers(); // Atualiza a lista
    }
  }
}