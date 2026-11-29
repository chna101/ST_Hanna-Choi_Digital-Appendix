// Query B.10
// Participants per interaction and the block or actor each represents.

MATCH (i:INTERACTION)<-[:IS_PART_OF]-(ll:LIFELINE)
MATCH (ll)-[:REPRESENTS]->(inst:INSTANCE)-[:IS_INSTANCE_OF]->(b)
RETURN i.name AS interaction,
       coalesce(ll.name, inst.name) AS participant,
       b.name AS represents,
       labels(b)[0] AS kind
ORDER BY interaction, represents;
