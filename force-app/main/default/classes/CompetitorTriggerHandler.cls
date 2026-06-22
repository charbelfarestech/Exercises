public with sharing class CompetitorTriggerHandler extends TriggerHandler implements ITriggerHandler {

    private Map<Id, Competitor__c> newMap;
    private Map<Id, Competitor__c> oldMap;
    private List<Competitor__c> triggerNew;
    private List<Competitor__c> triggerOld;
    
    public CompetitorTriggerHandler() {
        this.newMap = (Map<Id, Competitor__c>) Trigger.newMap;
        this.oldMap = (Map<Id, Competitor__c>) Trigger.oldMap;
        this.triggerNew = (List<Competitor__c>) Trigger.new;
        this.triggerOld = (List<Competitor__c>) Trigger.old;
    }
    
    public static Boolean triggerDisabled = false;
    
    public Boolean isDisabled() {
        return triggerDisabled;
    }
    
    public override void beforeInsert() {
        // FIXED: Call the updated solution method name with correct parameters
        Exercise3.checkCompetitorLinks(triggerNew, oldMap, newMap);
    }
    
    public override void beforeUpdate() {
        // FIXED: Call the updated solution method name with correct parameters
        Exercise3.checkCompetitorLinks(triggerNew, oldMap, newMap);
    }

    public override void afterInsert() {
        // Call the rule 2 sync engine
        Exercise3.syncCompetitorToOpportunity(triggerNew);
    }

    // Empty hook overrides to satisfy the framework interface
    public override void afterUpdate() {}
    public override void beforeDelete() {}
    public override void afterDelete() {}
    public override void afterUnDelete() {}
}