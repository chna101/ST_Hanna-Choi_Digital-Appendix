// Query B.13
// Mode setup for the satellite example: PL_Task.

MERGE (mPwr:STATE {id:'mode_power_check'})    SET mPwr.name = 'Power Check'
MERGE (mExec:STATE {id:'mode_task_exec'})     SET mExec.name = 'Task Execution'
MERGE (mDone:STATE {id:'mode_task_complete'}) SET mDone.name = 'Task Completion'
WITH mPwr, mExec, mDone
MATCH (br:SD:HYPERNODE {operator:'break'})-[:IS_PART_OF]->(:INTERACTION {name:'PL Tasks'})
  WHERE EXISTS { (br)<-[:IS_PART_OF]-(:SD:HYPERNODE:OPERAND {guard:'SoC < 40%'}) }
MATCH (pr:SD:HYPERNODE {operator:'par'})-[:IS_PART_OF]->(:INTERACTION {name:'PL Tasks'})
MATCH (al:SD:HYPERNODE {operator:'alt'})-[:IS_PART_OF]->(:INTERACTION {name:'PL Tasks'})
MERGE (br)-[:IS_PART_OF]->(mPwr)
MERGE (pr)-[:IS_PART_OF]->(mExec)
MERGE (al)-[:IS_PART_OF]->(mDone);
