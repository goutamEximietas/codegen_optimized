// Neo4j Cypher script for warehouse route planning and integration

// Create constraints
CREATE CONSTRAINT IF NOT EXISTS ON (w:Warehouse) ASSERT w.id IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS ON (a:Aisle) ASSERT a.id IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS ON (s:Section) ASSERT s.id IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS ON (p:Product) ASSERT p.id IS UNIQUE;

// Create sample warehouse layout nodes
MERGE (w:Warehouse {id: 'WH1', name: 'Main Warehouse'})
MERGE (a1:Aisle {id: 'A1', name: 'Aisle 1'})
MERGE (a2:Aisle {id: 'A2', name: 'Aisle 2'})
MERGE (s1:Section {id: 'S1', name: 'Section 1'})
MERGE (s2:Section {id: 'S2', name: 'Section 2'})
MERGE (p1:Product {id: 'P1', name: 'Product 1'})
MERGE (p2:Product {id: 'P2', name: 'Product 2'})

// Create relationships
MERGE (w)-[:HAS_AISLE]->(a1)
MERGE (w)-[:HAS_AISLE]->(a2)
MERGE (a1)-[:HAS_SECTION]->(s1)
MERGE (a2)-[:HAS_SECTION]->(s2)
MERGE (s1)-[:STORES]->(p1)
MERGE (s2)-[:STORES]->(p2)

// Create weighted relationships for route optimization
MERGE (a1)-[:CONNECTED_TO {distance: 10}]->(a2)
MERGE (a2)-[:CONNECTED_TO {distance: 10}]->(a1)

// Sample query to find shortest path between aisles
// MATCH (start:Aisle {id: 'A1'}), (end:Aisle {id: 'A2'})
// CALL gds.shortestPath.dijkstra.stream({
//   sourceNode: start,
//   targetNode: end,
//   relationshipWeightProperty: 'distance'
// })
// YIELD nodeId, cost
// RETURN gds.util.asNode(nodeId).name AS name, cost
