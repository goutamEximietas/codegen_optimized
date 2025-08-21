"""
Redis caching layer management for inventory items and session management
Includes TTL settings and cache invalidation strategies
"""
import redis
import json

class RedisCacheManager:
    def __init__(self, host='localhost', port=6379, db=0, inventory_ttl=300, session_ttl=3600):
        self.redis_client = redis.StrictRedis(host=host, port=port, db=db, decode_responses=True)
        self.inventory_ttl = inventory_ttl  # Inventory cache TTL in seconds
        self.session_ttl = session_ttl      # Session TTL in seconds

    # Inventory caching methods
    def cache_inventory(self, product_id, inventory_data):
        key = f"inventory:{product_id}"
        value = json.dumps(inventory_data)
        self.redis_client.setex(key, self.inventory_ttl, value)

    def get_inventory(self, product_id):
        key = f"inventory:{product_id}"
        data = self.redis_client.get(key)
        if data:
            return json.loads(data)
        return None

    def invalidate_inventory_cache(self, product_id):
        key = f"inventory:{product_id}"
        self.redis_client.delete(key)

    # Session management methods
    def create_session(self, session_id, session_data):
        key = f"session:{session_id}"
        value = json.dumps(session_data)
        self.redis_client.setex(key, self.session_ttl, value)

    def get_session(self, session_id):
        key = f"session:{session_id}"
        data = self.redis_client.get(key)
        if data:
            return json.loads(data)
        return None

    def invalidate_session(self, session_id):
        key = f"session:{session_id}"
        self.redis_client.delete(key)

# Unit test
if __name__ == '__main__':
    cache_manager = RedisCacheManager(inventory_ttl=10, session_ttl=20)

    product_id = 'prod-456'
    inventory_data = {'available': 50, 'reserved': 5}
    session_id = 'sess-123'
    session_data = {'user_id': 'user-789', 'expires': '2024-12-31T23:59:59Z'}

    print('Caching inventory...')
    cache_manager.cache_inventory(product_id, inventory_data)
    print('Cached inventory:', cache_manager.get_inventory(product_id))

    print('Caching session...')
    cache_manager.create_session(session_id, session_data)
    print('Cached session:', cache_manager.get_session(session_id))

    print('Invalidating inventory cache...')
    cache_manager.invalidate_inventory_cache(product_id)
    print('Inventory after invalidation:', cache_manager.get_inventory(product_id))

    print('Invalidating session...')
    cache_manager.invalidate_session(session_id)
    print('Session after invalidation:', cache_manager.get_session(session_id))
