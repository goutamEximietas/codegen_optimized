// Integration tests for task management flow

const request = require('supertest');
const app = require('../../src/app');

describe('Task Management Integration Tests', () => {
  let taskId;

  test('Create a new task', async () => {
    const response = await request(app).post('/api/tasks').send({ title: 'Integration Test Task', description: 'Integration test description' });
    expect(response.statusCode).toBe(201);
    taskId = response.body.id;
  });

  test('Update the created task', async () => {
    const response = await request(app).put(`/api/tasks/${taskId}`).send({ title: 'Updated Task Title' });
    expect(response.statusCode).toBe(200);
    expect(response.body.title).toBe('Updated Task Title');
  });

  test('Delete the created task', async () => {
    const response = await request(app).delete(`/api/tasks/${taskId}`);
    expect(response.statusCode).toBe(204);
  });
});
