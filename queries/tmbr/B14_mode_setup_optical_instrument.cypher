// Query B.14
// Mode setup for the optical-instrument example of Salado and Wach [10] (their
// Figure 11): the mission-lifetime loop (with the par of concurrent exchanges
// it contains) realises a single Mission mode.

MERGE (mMiss:STATE {id:'mode_mission'}) SET mMiss.name = 'Mission'
WITH mMiss
MATCH (i:INTERACTION {name:'Figure11'})
MATCH (loop:SD:HYPERNODE {operator:'loop'})-[:IS_PART_OF]->(i)
MERGE (loop)-[:IS_PART_OF]->(mMiss);
