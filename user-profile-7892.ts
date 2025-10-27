import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar" alt="{{userProfile.firstName}} {{userProfile.lastName}}" class="avatar">
        <div class="user-info">
          <h1>{{userProfile.firstName}} {{userProfile.lastName}}</h1>
          <p class="email">{{userProfile.email}}</p>
          <p class="phone">{{userProfile.phone}}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-section">
          <h2>About</h2>
          <p>{{userProfile.bio}}</p>
        </div>
        
        <div class="detail-section">
          <h2>Account Information</h2>
          <ul>
            <li><strong>Member since:</strong> {{userProfile.joinDate | date}}</li>
            <li><strong>Status:</strong> 
              <span [class]="'status ' + (userProfile.isActive ? 'active' : 'inactive')">
                {{userProfile.isActive ? 'Active' : 'Inactive'}}
              </span>
            </li>
          </ul>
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
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email, .phone {
      margin: 5px 0;
      color: #666;
    }
    
    .detail-section {
      margin-bottom: 20px;
    }
    
    .detail-section h2 {
      margin-bottom: 10px;
      color: #444;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
    
    .status {
      padding: 2px 8px;
      border-radius: 4px;
      font-size: 0.9em;
    }
    
    .active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    avatar: 'https://via.placeholder.com/100x100/4285f4/ffffff?text=JD',
    bio: 'Software developer with 5 years of experience in web technologies. Passionate about creating user-friendly applications and solving complex problems.',
    joinDate: new Date('2020-05-15'),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
    // Initialization logic can go here
  }
}