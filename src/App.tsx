import React from 'react';
import { Routes, Route } from 'react-router-dom';

const App: React.FC = () => {
  return (
    <Routes>
      <Route path="/" element={<div>Welcome to Task Management App</div>} />
      {/* Routes for order submission, tracking, inventory etc. will be added here */}
    </Routes>
  );
};

export default App;
