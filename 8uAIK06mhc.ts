// Módulo Angular com Componentes e Serviços
// Arquivo gerado aleatoriamente

import { NgModule, Component, Injectable } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { Observable, of } from 'rxjs';

// Interface para dados do usuário
export interface UserData {
  id: number;
  name: string;
  email: string;
}

// Serviço
@Injectable({
  providedIn: 'root'
})
export class MyRandomService {
  private users: UserData[] = [
    { id: 1, name: 'João Silva', email: 'joao@example.com' },
    { id: 2, name: 'Maria Souza', email: 'maria@example.com' },
    { id: 3, name: 'Pedro Costa', email: 'pedro@example.com' }
  ];

  constructor() { }

  getUsers(): Observable<UserData[]> {
    return of(this.users);
  }

  getUserById(id: number): Observable<UserData | undefined> {
    const user = this.users.find(u => u.id === id);
    return of(user);
  }

  addUser(user: UserData): void {
    this.users.push(user);
  }

  updateUser(id: number, updatedUser: UserData): Observable<boolean> {
    const index = this.users.findIndex(u => u.id === id);
    if (index !== -1) {
      this.users[index] = updatedUser;
      return of(true);
    }
    return of(false);
  }

  deleteUser(id: number): Observable<boolean> {
    const initialLength = this.users.length;
    this.users = this.users.filter(u => u.id !== id);
    return of(initialLength !== this.users.length);
  }
}

// Componente
@Component({
  selector: 'app-random-component',
  template: `
    <div>
      <h2>Componente Angular Gerado Aleatoriamente</h2>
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
export class MyRandomComponent {
  message = 'Olá, este é um componente Angular gerado aleatoriamente!';

  updateMessage() {
    this.message = 'Mensagem atualizada após o clique!';
  }
}

// Módulo
@NgModule({
  declarations: [
    MyRandomComponent
  ],
  imports: [
    BrowserModule
  ],
  exports: [
    MyRandomComponent
  ],
  providers: [MyRandomService]
})
export class MyRandomModule { }