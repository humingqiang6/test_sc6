import React from 'react';

const MyComponent = ({ message }) => {
  return (
    <div className="my-component">
      <h1>{message}</h1>
      <p>This is a sample React component</p>
    </div>
  );
};

export default MyComponent;