import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar" alt="Profile Picture" class="avatar">
        <h1>{{ userProfile.name }}</h1>
      </div>
      <div class="profile-details">
        <div class="detail-item">
          <strong>Email:</strong> {{ userProfile.email }}
        </div>
        <div class="detail-item">
          <strong>Phone:</strong> {{ userProfile.phone }}
        </div>
        <div class="detail-item">
          <strong>Address:</strong> {{ userProfile.address }}
        </div>
        <div class="detail-item">
          <strong>Member Since:</strong> {{ userProfile.joinDate | date }}
        </div>
        <div class="bio-section">
          <strong>Bio:</strong>
          <p>{{ userProfile.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
    }
    
    .profile-header h1 {
      margin: 10px 0 0 0;
      color: #333;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 12px;
      padding: 8px 0;
      border-bottom: 1px solid #eee;
    }
    
    .bio-section {
      margin-top: 15px;
    }
    
    .bio-section p {
      margin: 8px 0 0 0;
      line-height: 1.5;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main Street, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and learning new technologies.',
    avatar: 'https://via.placeholder.com/120x120/4285f4/ffffff?text=JD',
    joinDate: new Date('2022-01-15')
  };

  constructor() { }

  ngOnInit(): void {
  }
}