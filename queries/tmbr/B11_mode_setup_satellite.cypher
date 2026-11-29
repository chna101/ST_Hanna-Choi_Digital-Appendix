// B.12 Mode setup for the satellite example: File update.
// The interaction is named 'Satellite_OBC' in the single-diagram model and
// 'File update' in the two-diagram model, so both names are matched here.
MERGE (mUpd:STATE {id:'mode_update'}) SET mUpd.name = 'Update'
WITH mUpd
MATCH (i:INTERACTION) WHERE i.name IN ['Satellite_OBC', 'File update']
MATCH (loop:SD:HYPERNODE {operator:'loop'})-[:IS_PART_OF]->(i)
MERGE (loop)-[:IS_PART_OF]->(mUpd);
