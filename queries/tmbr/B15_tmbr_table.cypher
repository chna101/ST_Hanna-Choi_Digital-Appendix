// Query B.15
// TMBR table per interaction: for each mode, the fragments that realise it,
// their guards and their required messages.

MATCH (i:INTERACTION)
MATCH (start:MESSAGE)-[:IS_PART_OF]->(i)
WHERE NOT (:MESSAGE)-[:CONTROL_FLOW]->(start)
MATCH gp = (start)-[:CONTROL_FLOW*0..]->(m:MESSAGE)
WITH i, m, min(length(gp)) AS pos
// then, group the mode-linked messages, ordered by that position
MATCH (mode:STATE)<-[:IS_PART_OF]-(top:SD:HYPERNODE) WHERE top.operator IS NOT NULL
MATCH (frag:SD:HYPERNODE)-[:IS_PART_OF*0..]->(top) WHERE frag.operator IS NOT NULL
MATCH (frag)-[:IS_PART_OF]->(i)
MATCH (frag)<-[:IS_PART_OF]-(op:SD:HYPERNODE:OPERAND)<-[:IS_PART_OF]-(se:EVENT)-[:IS_PART_OF]->(m)
WHERE se.id = m.sendEvent
WITH i, mode, frag, op, m, pos
ORDER BY pos
RETURN i.name AS interaction, mode.name AS mode,
       frag.operator AS fragment, op.guard AS condition,
       collect(m.name) AS required_messages
ORDER BY interaction, mode, fragment;
