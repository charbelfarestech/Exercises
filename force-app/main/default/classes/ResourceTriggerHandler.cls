
public with sharing class ResourceTriggerHandler extends TriggerHandler implements ITriggerHandler {

    private Map<Id, Resource_reservation__c> newMap;
    private Map<Id, Resource_reservation__c> oldMap;
    private List<Resource_reservation__c> triggerNew;
    private List<Resource_reservation__c> triggerOld;
    
    public ResourceTriggerHandler() {
        this.newMap = (Map<Id, Resource_reservation__c>) Trigger.newMap;
        this.oldMap = (Map<Id, Resource_reservation__c>) Trigger.oldMap;
        this.triggerNew = (List<Resource_reservation__c>) Trigger.new;
        this.triggerOld = (List<Resource_reservation__c>) Trigger.old;
    }
    
    public static Boolean triggerDisabled = false;
    
    public Boolean isDisabled() {
        return triggerDisabled;
    }
    
    public override void beforeInsert() {
        // FIXED: Call the updated solution method name with correct parameters
         ResourceReservationCheck.ResourceReservationCheck(triggerNew, oldMap);}
    
    public override void beforeUpdate() {
        // FIXED: Call the updated solution method name with correct parameters
        ResourceReservationCheck.ResourceReservationCheck(triggerNew, oldMap);
    }

    public override void afterInsert() {
      
    
    }

    // Empty hook overrides to satisfy the framework interface
    public override void afterUpdate() {}
    public override void beforeDelete() {}
    public override void afterDelete() {}
    public override void afterUnDelete() {}
}
    
