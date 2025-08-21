// E2E test scripts for critical user flows using Playwright

const { test, expect } = require('@playwright/test');

test.describe('Critical User Flows', () => {
  test('User can create, update, and delete a task', async ({ page }) => {
    await page.goto('http://localhost:3000');

    // Create a new task
    await page.click('button#create-task');
    await page.fill('input#task-title', 'E2E Test Task');
    await page.fill('textarea#task-desc', 'E2E test description');
    await page.click('button#submit-task');

    // Verify task creation
    await expect(page.locator('text=E2E Test Task')).toBeVisible();

    // Update the task
    await page.click('button#edit-task');
    await page.fill('input#task-title', 'Updated E2E Test Task');
    await page.click('button#submit-task');

    // Verify task update
    await expect(page.locator('text=Updated E2E Test Task')).toBeVisible();

    // Delete the task
    await page.click('button#delete-task');

    // Verify task deletion
    await expect(page.locator('text=Updated E2E Test Task')).not.toBeVisible();
  });
});
