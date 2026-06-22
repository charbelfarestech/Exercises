trigger OfferTrigger on  Offer__c (before insert) {
if (Trigger.isBefore && Trigger.isInsert) {
        Exercise4.autoPopulateOfferIdentifiers(Trigger.new);
    }
}