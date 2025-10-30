import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'https://via.placeholder.com/150'" 
          [alt]="user.name"
          class="profile-avatar"
        >
        <div class="profile-info">
          <h2>{{ user.name }}</h2>
          <p class="email">{{ user.email }}</p>
          <p class="join-date">Member since: {{ user.joinDate | date:'longDate' }}</p>
        </div>
      </div>
      <div class="profile-body">
        <p *ngIf="user.bio" class="bio">{{ user.bio }}</p>
        <div class="user-stats">
          <div class="stat">
            <span class="stat-value">{{ user.id }}</span>
            <span class="stat-label">User ID</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      border: 1px solid #ddd;
      border-radius: 8px;
      overflow: hidden;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      padding: 20px;
      background-color: #f9f9f9;
      border-bottom: 1px solid #eee;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .profile-info h2 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 5px 0;
    }
    
    .join-date {
      color: #888;
      font-size: 0.9em;
      margin: 0;
    }
    
    .profile-body {
      padding: 20px;
    }
    
    .bio {
      color: #555;
      line-height: 1.6;
    }
    
    .user-stats {
      display: flex;
      margin-top: 20px;
    }
    
    .stat {
      text-align: center;
      margin-right: 30px;
    }
    
    .stat-value {
      display: block;
      font-size: 1.5em;
      font-weight: bold;
      color: #333;
    }
    
    .stat-label {
      font-size: 0.8em;
      color: #888;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: User;
  
  constructor() { }
}