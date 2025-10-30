import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <div class="profile-header">
        <img [src]="user.avatar || 'https://via.placeholder.com/150'" alt="User Avatar" class="avatar">
        <div class="user-info">
          <h1>{{ user.firstName }} {{ user.lastName }}</h1>
          <p class="email">{{ user.email }}</p>
          <p class="status" [class.active]="user.isActive" [class.inactive]="!user.isActive">
            {{ user.isActive ? 'Active' : 'Inactive' }}
          </p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ user.phone }}</span>
        </div>
        
        <div class="detail-item">
          <label>Address:</label>
          <span>{{ user.address }}</span>
        </div>
        
        <div class="detail-item">
          <label>Member Since:</label>
          <span>{{ user.joinDate | date:'mediumDate' }}</span>
        </div>
        
        <div class="detail-item">
          <label>Bio:</label>
          <p class="bio">{{ user.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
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
      margin-right: 20px;
      object-fit: cover;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email {
      color: #666;
      margin: 0 0 5px 0;
    }
    
    .status {
      padding: 4px 8px;
      border-radius: 4px;
      font-size: 0.9em;
      font-weight: bold;
    }
    
    .status.active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .status.inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
      display: flex;
      flex-direction: column;
    }
    
    .detail-item label {
      font-weight: bold;
      margin-bottom: 4px;
      color: #555;
    }
    
    .detail-item span, .detail-item p {
      margin: 0;
      color: #333;
    }
    
    .bio {
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web development. Passionate about creating user-friendly applications.',
    avatar: 'https://via.placeholder.com/150',
    joinDate: new Date('2022-01-15'),
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
  }
}