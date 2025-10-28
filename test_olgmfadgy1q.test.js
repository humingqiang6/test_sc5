import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent', () => {
  test('renders the component with the correct name', () => {
    const mockClick = jest.fn();
    render(<SampleComponent name="John" onClick={mockClick} />);
    
    expect(screen.getByText(/Hello, John!/i)).toBeInTheDocument();
  });

  test('calls onClick when button is clicked', () => {
    const mockClick = jest.fn();
    render(<SampleComponent name="Jane" onClick={mockClick} />);
    
    const button = screen.getByText(/Click me/i);
    fireEvent.click(button);
    
    expect(mockClick).toHaveBeenCalledTimes(1);
  });

  test('displays different names correctly', () => {
    const { rerender } = render(<SampleComponent name="Alice" onClick={jest.fn()} />);
    
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
    
    rerender(<SampleComponent name="Bob" onClick={jest.fn()} />);
    
    expect(screen.getByText(/Hello, Bob!/i)).toBeInTheDocument();
  });
});