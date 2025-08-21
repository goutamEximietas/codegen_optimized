/**
 * Load testing script for order ingestion
 * Using Artillery as the load testing tool
 *
 * Target: 10,000 TPS with 95th percentile latency under 500ms
 */

module.exports = {
  config: {
    target: 'http://localhost:3000',
    phases: [
      { duration: 60, arrivalRate: 10000 }, // 10K requests per second for 60 seconds
    ],
    defaults: {
      headers: {
        'Content-Type': 'application/json'
      }
    }
  },
  scenarios: [
    {
      flow: [
        {
          post: {
            url: '/api/orders',
            json: {
              orderId: '{{ $randomInt }}',
              item: 'Sample Item',
              quantity: 1
            }
          }
        }
      ]
    }
  ]
};
