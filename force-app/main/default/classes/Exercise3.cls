public with sharing class Exercise3 {

    /**
     * Rule 1: Checks for duplicate competitors on the same Quote or Opportunity
     */
    public static void checkCompetitorLinks(List<Competitor__c> newList, Map<Id,Competitor__c> oldMap, Map<Id,Competitor__c> newMap) {

        // Tracking parent IDs to ensure we only look up records on the SAME deals
        Set<Id> targetQuoteIds = new Set<Id>();
        Set<Id> targetOppIds = new Set<Id>();

        // Creating a map of Account IDs to Competitors. One for the quotes and one for the opps
        Map<Id,Competitor__c> accountIdsToCompetitorForQuotesMap = new Map<Id,Competitor__c>();
        Map<Id,Competitor__c> accountIdsToCompetitorForOppsMap = new Map<Id,Competitor__c>();

        // Looping over the new list of created competitors
        for(Competitor__c comp : newList) {

            // If the old map is null (ie: in a create state) or the quote has been changed or the account has been changed
            if(
                (oldMap == null || oldMap.get(comp.Id).Quote__c != comp.Quote__c || oldMap.get(comp.Id).Account__c != comp.Account__c)
                    &&
                (comp.Quote__c != null && comp.Account__c != null)
            ) {
                // Add the account Id and the competitor to the corresponding map
                accountIdsToCompetitorForQuotesMap.put(comp.Account__c, comp);
                targetQuoteIds.add(comp.Quote__c); 
            }

            // If the old map is null (ie: in a create state) or the opportunity has been changed or the account has been changed
            if(
                (oldMap == null || oldMap.get(comp.Id).Opportunity__c != comp.Opportunity__c || oldMap.get(comp.Id).Account__c != comp.Account__c)
                    &&
                (comp.Opportunity__c != null && comp.Account__c != null)
            ) {
                // Add the account Id and the competitor to the corresponding map
                accountIdsToCompetitorForOppsMap.put(comp.Account__c, comp);
                targetOppIds.add(comp.Opportunity__c); 
            }
        }

        // If the map isn't empty
        if(!accountIdsToCompetitorForQuotesMap.isEmpty()) {
            for(Competitor__c comp : [SELECT Id, Account__c, Quote__c FROM Competitor__c WHERE Account__c IN :accountIdsToCompetitorForQuotesMap.keySet() AND Quote__c IN :targetQuoteIds]) {

                // If the competitor is not part of the current transaction
                if(newMap == null || (newMap != null && !newMap.keySet().contains(comp.Id))) {
                    // Getting the competitor from the filled map
                    Competitor__c accountComp = accountIdsToCompetitorForQuotesMap.get(comp.Account__c);

                    // Adding the error
                    accountComp.addError('This account is already related to this quote through a competitor');
                }
            }
        }

        // If the map isn't empty
        if(!accountIdsToCompetitorForOppsMap.isEmpty()) {
            for(Competitor__c comp : [SELECT Id, Account__c, Opportunity__c FROM Competitor__c WHERE Account__c IN :accountIdsToCompetitorForOppsMap.keySet() AND Opportunity__c IN :targetOppIds]) {

                // If the competitor is not part of the current transaction
                if(newMap == null || (newMap != null && !newMap.keySet().contains(comp.Id))) {
                    // Getting the competitor from the filled map
                    Competitor__c accountComp = accountIdsToCompetitorForOppsMap.get(comp.Account__c);

                    // Adding the error
                    accountComp.addError('This account is already related to this opportunity through a competitor');
                }
            }
        }
    }

    /**
     * Rule 2: Automatically map Quote competitors up to the parent Opportunity
     */
    public static void syncCompetitorToOpportunity(List<Competitor__c> records) {
        Set<Id> quoteIds = new Set<Id>();
        List<Competitor__c> quoteCompetitors = new List<Competitor__c>();

        for (Competitor__c c : records) {
            if (c.Quote__c != null && c.Account__c != null) {
                quoteIds.add(c.Quote__c);
                quoteCompetitors.add(c);
            }
        }

        if (quoteIds.isEmpty()) return;

        Map<Id, Quote> parentQuotes = new Map<Id, Quote>([SELECT Id, OpportunityId FROM Quote WHERE Id IN :quoteIds]);
        
        Set<Id> targetOppIds = new Set<Id>();
        Set<Id> accountIds = new Set<Id>();
        
        for (Competitor__c c : quoteCompetitors) {
            Quote q = parentQuotes.get(c.Quote__c);
            if (q != null && q.OpportunityId != null) {
                targetOppIds.add(q.OpportunityId);
                accountIds.add(c.Account__c);
            }
        }

        Set<String> existingOppCombos = new Set<String>();
        for (Competitor__c ec : [SELECT Account__c, Opportunity__c FROM Competitor__c WHERE Account__c IN :accountIds AND Opportunity__c IN :targetOppIds]) {
            existingOppCombos.add(ec.Account__c + '-' + ec.Opportunity__c);
        }

        List<Competitor__c> listingsToCreate = new List<Competitor__c>();
        Set<String> batchDeduplicator = new Set<String>();
        Map<Id, Account> accountNamesMap = new Map<Id, Account>([SELECT Id, Name FROM Account WHERE Id IN :accountIds]);

        for (Competitor__c c : quoteCompetitors) {
            Quote q = parentQuotes.get(c.Quote__c);
            if (q != null && q.OpportunityId != null) {
                String trackingKey = c.Account__c + '-' + q.OpportunityId;
                
                if (!existingOppCombos.contains(trackingKey) && !batchDeduplicator.contains(trackingKey)) {
                    String companyName = accountNamesMap.containsKey(c.Account__c) ? accountNamesMap.get(c.Account__c).Name : 'System';
                    
                    listingsToCreate.add(new Competitor__c(
                        Name = companyName + ' - Opp Competitor', 
                        Account__c = c.Account__c,
                        Opportunity__c = q.OpportunityId
                    ));
                    batchDeduplicator.add(trackingKey);
                }
            }
        }

        if (!listingsToCreate.isEmpty()) {
            insert listingsToCreate;
        }
    }
}