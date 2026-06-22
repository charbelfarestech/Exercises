

public with sharing class Exercise4 {

    /**
     * Automatically calculates and populates the auto-incrementing Identifier__c on fresh Offers.
     */
    public static void autoPopulateOfferIdentifiers(List<Offer__c> newOffers) {
        Set<Id> parentOppIds = new Set<Id>();

        // Gather all parent Opportunity IDs from the incoming batch
        for (Offer__c offer : newOffers) {
            if (offer.Opportunity__c != null) {
                parentOppIds.add(offer.Opportunity__c);
            }
        }

        if (parentOppIds.isEmpty()) return;

        // Fetch parent Opportunity Identifiers
        Map<Id, Opportunity> parentOppsMap = new Map<Id, Opportunity>([
            SELECT Id, Identifier__c FROM Opportunity WHERE Id IN :parentOppIds
        ]);

        // Aggregate query to find the current highest number of offers per Opportunity
        Map<Id, Integer> currentOfferCountsMap = new Map<Id, Integer>();
        for (AggregateResult ar : [
            SELECT Opportunity__c, COUNT(Id) total 
            FROM Offer__c 
            WHERE Opportunity__c IN :parentOppIds 
            GROUP BY Opportunity__c
        ]) {
            currentOfferCountsMap.put((Id)ar.get('Opportunity__c'), (Integer)ar.get('total'));
        }

        // Loop through the new offers to assign their generated identifiers
        for (Offer__c offer : newOffers) {
            if (offer.Opportunity__c == null) continue;

            Opportunity parentOpp = parentOppsMap.get(offer.Opportunity__c);
            if (parentOpp == null || String.isBlank(parentOpp.Identifier__c)) continue;

            // Get the current running sequence index for this parent Opportunity
            Integer nextIndex = currentOfferCountsMap.containsKey(offer.Opportunity__c) 
                ? currentOfferCountsMap.get(offer.Opportunity__c) 
                : 0;

            // Format the counter to a 3-digit padded string (e.g., 0 -> "000", 1 -> "001")
            String paddedCounter = String.valueOf(nextIndex).leftPad(3, '0');

            // Set the final identifier string (Example: "EIT-000")
            offer.Identifier__c = parentOpp.Identifier__c + '-' + paddedCounter;

            // Increment the counter in memory in case the batch contains multiple offers for the SAME opportunity
            currentOfferCountsMap.put(offer.Opportunity__c, nextIndex + 1);
        }
    }
}