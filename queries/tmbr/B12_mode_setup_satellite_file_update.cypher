// Query B.12
// Mode setup for the satellite example: File_Update.

MERGE (mUpd:STATE {id:'mode_update'}) SET mUpd.name = 'Update'
WITH mUpd
MATCH (i:INTERACTION {name:'Satellite_OBC'})
MATCH (loop:SD:HYPERNODE {operator:'loop'})-[:IS_PART_OF]->(i)
MERGE (loop)-[:IS_PART_OF]->(mUpd);
