import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar: string;
  bio: string;
  role: string;
  location: string;
  joinDate: Date;
  followers: number;
  following: number;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img *ngIf="user.avatar" [src]="user.avatar" alt="Avatar" class="avatar" />
        <h1>{{ user.name }}</h1>
        <p class="role">{{ user.role }}</p>
      </div>

      <div class="profile-meta">
        <div class="meta-item">
          <span class="label">Location:</span>
          <span class="value">{{ user.location }}</span>
        </div>
        <div class="meta-item">
          <span class="label">Member since:</span>
          <span class="value">{{ user.joinDate | date:'MMMM d, yyyy' }}</span>
        </div>
        <div class="meta-item">
          <span class="label">Email:</span>
          <span class="value">{{ user.email }}</span>
        </div>
      </div>

      <div class="profile-stats">
        <div class="stat">
          <span class="stat-number">{{ user.followers }}</span>
          <span class="stat-label">Followers</span>
        </div>
        <div class="stat">
          <span class="stat-number">{{ user.following }}</span>
          <span class="stat-label">Following</span>
        </div>
      </div>

      <div class="profile-bio">
        <h2>About</h2>
        <p>{{ user.bio }}</p>
      </div>

      <div class="profile-actions">
        <button (click)="sendMessage()">Send Message</button>
        <button (click)="followUser()">Follow</button>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 0 auto;
      padding: 20px;
      background: #fff;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }

    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
    }

    .role {
      color: #666;
      font-size: 0.9em;
    }

    .profile-meta {
      display: flex;
      flex-direction: column;
      gap: 8px;
      margin-bottom: 20px;
      padding: 15px;
      background: #f5f5f5;
      border-radius: 6px;
    }

    .meta-item {
      display: flex;
      justify-content: space-between;
    }

    .label {
      font-weight: 500;
      color: #555;
    }

    .value {
      color: #333;
    }

    .profile-stats {
      display: flex;
      justify-content: space-around;
      margin-bottom: 20px;
      padding: 15px;
      background: #e8f4fd;
      border-radius: 6px;
    }

    .stat {
      text-align: center;
    }

    .stat-number {
      display: block;
      font-size: 1.5em;
      font-weight: bold;
      color: #007bff;
    }

    .stat-label {
      font-size: 0.85em;
      color: #666;
    }

    .profile-bio {
      margin-bottom: 20px;
    }

    .profile-bio h2 {
      margin-top: 0;
      font-size: 1.2em;
    }

    .profile-actions {
      display: flex;
      gap: 10px;
    }

    button {
      flex: 1;
      padding: 10px 20px;
      border: none;
      border-radius: 4px;
      cursor: pointer;
      font-size: 1em;
    }

    button:first-child {
      background: #007bff;
      color: white;
    }

    button:last-child {
      background: #28a745;
      color: white;
    }

    button:hover {
      opacity: 0.9;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    avatar: 'https://via.placeholder.com/150',
    bio: 'Software developer passionate about building great products.',
    role: 'Frontend Developer',
    location: 'San Francisco, CA',
    joinDate: new Date('2023-01-15'),
    followers: 1234,
    following: 567
  };

  constructor() {}

  ngOnInit(): void {
    // Initialization logic if needed
  }

  sendMessage(): void {
    console.log('Send message to:', this.user.email);
    // Add message logic here
  }

  followUser(): void {
    console.log('Following user:', this.user.name);
    // Add follow logic here
  }
}
