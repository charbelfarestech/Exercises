@isTest
private class Exercise4Test {

    @isTest
    static void testBulkOfferIncrementalNaming() {
        // Setup parent opportunity with a 3-digit string code identifier
        Opportunity opp = new Opportunity(
            Name = 'Alpha Deal',
            Identifier__c = 'EIT',
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(14)
        );
        insert opp;

        // Build a simultaneous bulk array insert of 3 offers
        List<Offer__c> testOffers = new List<Offer__c>{
            new Offer__c(Opportunity__c = opp.Id),
            new Offer__c(Opportunity__c = opp.Id),
            new Offer__c(Opportunity__c = opp.Id)
        };

        Test.startTest();
        insert testOffers;
        Test.stopTest();

        // Verify all 3 records updated with sequential, 3-digit padded index stamps
        List<Offer__c> insertedOffers = [SELECT Identifier__c FROM Offer__c WHERE Opportunity__c = :opp.Id ORDER BY Identifier__c ASC];
        
        Assert.areEqual(3, insertedOffers.size());
        Assert.areEqual('EIT-000', insertedOffers[0].Identifier__c, 'First incremental offer sequence failed.');
        Assert.areEqual('EIT-001', insertedOffers[1].Identifier__c, 'Second incremental offer sequence failed.');
        Assert.areEqual('EIT-002', insertedOffers[2].Identifier__c, 'Third incremental offer sequence failed.');
    }
}