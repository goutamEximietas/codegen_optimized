// Unit tests for backend API endpoints

const request = require('supertest');
const app = require('../../src/app'); // Assuming Express app

describe('Backend API Unit Tests', () => {
  test('GET /api/tasks should return list of tasks', async () => {
    const response = await request(app).get('/api/tasks');
    expect(response.statusCode).toBe(200);
    expect(Array.isArray(response.body)).toBe(true);
  });

  test('POST /api/tasks should create a new task', async () => {
    const newTask = { title: 'Test Task', description: 'Test description' };
    const response = await request(app).post('/api/tasks').send(newTask);
    expect(response.statusCode).toBe(201);
    expect(response.body).toHaveProperty('id');
    expect(response.body.title).toBe(newTask.title);
  });
});
