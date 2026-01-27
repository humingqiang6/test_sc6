import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the component with a message', () => {
    const message = 'Hello, World!';
    render(<MyComponent message={message} />);
    
    const headingElement = screen.getByText(/Hello, World!/i);
    expect(headingElement).toBeInTheDocument();
  });

  test('renders the component without a message', () => {
    render(<MyComponent message="" />);
    
    const headingElement = screen.getByRole('heading');
    expect(headingElement).toBeInTheDocument();
  });
});