"""
Redis caching strategies for inventory availability with TTL and cache invalidation
"""
import redis
import json
import time

class InventoryCache:
    def __init__(self, redis_host='localhost', redis_port=6379, ttl=300):
        self.redis_client = redis.StrictRedis(host=redis_host, port=redis_port, decode_responses=True)
        self.ttl = ttl  # Time to live in seconds

    def cache_inventory(self, product_id, inventory_data):
        """Cache inventory data for a product with TTL"""
        key = f"inventory:{product_id}"
        value = json.dumps(inventory_data)
        self.redis_client.setex(key, self.ttl, value)

    def get_inventory(self, product_id):
        """Get cached inventory data for a product"""
        key = f"inventory:{product_id}"
        data = self.redis_client.get(key)
        if data:
            return json.loads(data)
        return None

    def invalidate_cache(self, product_id):
        """Invalidate cache for a product"""
        key = f"inventory:{product_id}"
        self.redis_client.delete(key)

# Unit test
if __name__ == '__main__':
    cache = InventoryCache(ttl=10)
    product_id = 'prod-123'
    inventory_data = {'available': 100, 'reserved': 10}

    print('Caching inventory...')
    cache.cache_inventory(product_id, inventory_data)

    print('Retrieving cached inventory...')
    cached = cache.get_inventory(product_id)
    print('Cached data:', cached)

    print('Invalidating cache...')
    cache.invalidate_cache(product_id)

    print('Retrieving after invalidation...')
    cached = cache.get_inventory(product_id)
    print('Cached data:', cached)  # Should be None
