import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class ApiService {
  private baseUrl = '';

  constructor(private http: HttpClient) {}

  /**
   * Configure the API service with a base URL
   */
  configure(config: ApiServiceConfig) {
    if (config.baseUrl) {
      this.baseUrl = config.baseUrl;
    }
  }

  /**
   * GET request
   */
  get<T>(endpoint: string, options?: { params?: HttpParams | { [param: string]: string | number | boolean }; }): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.get<T>(url, options);
  }

  /**
   * POST request
   */
  post<T>(endpoint: string, body: any, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.post<T>(url, body, options);
  }

  /**
   * PUT request
   */
  put<T>(endpoint: string, body: any, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.put<T>(url, body, options);
  }

  /**
   * DELETE request
   */
  delete<T>(endpoint: string, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.delete<T>(url, options);
  }

  /**
   * PATCH request
   */
  patch<T>(endpoint: string, body: any, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.patch<T>(url, body, options);
  }
}