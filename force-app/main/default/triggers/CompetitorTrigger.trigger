trigger CompetitorTrigger on Competitor__c (before insert, before update, after insert) {
    if (Trigger.isBefore) {
        // Pass the lists and maps exactly as checkCompetitorLinks demands
        Exercise3.checkCompetitorLinks(Trigger.new, Trigger.oldMap, Trigger.newMap);
    }
    else if (Trigger.isAfter) {
        if (Trigger.isInsert) {
            Exercise3.syncCompetitorToOpportunity(Trigger.new);
        }
    }
}