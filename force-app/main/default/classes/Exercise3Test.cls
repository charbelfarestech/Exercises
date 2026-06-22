@isTest
private class Exercise3Test {

    @TestSetup
    static void makeData(){
        // Setup shared data for all test variations
        Account competitorAcc1 = new Account(Name = 'Zeta Alpha Ltd');
        Account competitorAcc2 = new Account(Name = 'Beta Omega Corp');
        insert new List<Account>{competitorAcc1, competitorAcc2};
        
        Opportunity opp = new Opportunity(
            Name = 'Project Titan Enterprise', 
            StageName = 'Prospecting', 
            CloseDate = Date.today().addDays(30)
        );
        insert opp;
        
        Quote q = new Quote(Name = 'Titan Ultimate Proposal', OpportunityId = opp.Id);
        insert q;
    }

    @isTest
    static void testQuoteCompetitorCreatesOpportunityCompetitor() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Zeta Alpha Ltd' LIMIT 1];
        Quote q = [SELECT Id, OpportunityId FROM Quote LIMIT 1];

        Test.startTest();
        Competitor__c quoteComp = new Competitor__c(Account__c = acc.Id, Quote__c = q.Id);
        insert quoteComp;
        Test.stopTest();

        // Verify Rule 2: Cloned upward to the Opportunity
        List<Competitor__c> oppComps = [SELECT Id, Name FROM Competitor__c WHERE Account__c = :acc.Id AND Opportunity__c = :q.OpportunityId];
        Assert.areEqual(1, oppComps.size(), 'A matching competitor record should have been created on the parent Opportunity.');
        Assert.isTrue(oppComps[0].Name.contains('Zeta Alpha Ltd'), 'The auto-generated name should dynamically reference the Account name.');
    }

    @isTest
    static void testUpdatePathDoesNotTriggerFalseDuplicateError() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Zeta Alpha Ltd' LIMIT 1];
        Quote q = [SELECT Id FROM Quote LIMIT 1];

        Competitor__c quoteComp = new Competitor__c(Name = 'Initial Name', Account__c = acc.Id, Quote__c = q.Id);
        insert quoteComp;

        Test.startTest();
        // Modify an unrelated text field to fire an UPDATE database operation
        quoteComp.Name = 'Updated Manual Name';
        update quoteComp;
        Test.stopTest();

        // Verify that the record saved successfully without failing its own duplicate filter validation
        Competitor__c updatedComp = [SELECT Name FROM Competitor__c WHERE Id = :quoteComp.Id];
        Assert.areEqual('Updated Manual Name', updatedComp.Name, 'The record update should have bypassed the uniqueness engine.');
    }

    @isTest
    static void testDuplicateOnQuoteThrowsError() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Zeta Alpha Ltd' LIMIT 1];
        Quote q = [SELECT Id FROM Quote LIMIT 1];

        Competitor__c quoteComp1 = new Competitor__c(Account__c = acc.Id, Quote__c = q.Id);
        insert quoteComp1;

        Competitor__c duplicateComp = new Competitor__c(Account__c = acc.Id, Quote__c = q.Id);

        Test.startTest();
        try {
            insert duplicateComp;
            Assert.fail('The uniqueness engine should have blocked this duplicate insertion.');
        } catch (DmlException e) {
            Assert.isTrue(e.getMessage().contains('This account is already related to this quote through a competitor'), 
                'Expected Quote specific error message. Got: ' + e.getMessage());
        }
        Test.stopTest();
    }

    @isTest
    static void testDuplicateOnOpportunityThrowsError() {
        Account acc = [SELECT Id FROM Account WHERE Name = 'Zeta Alpha Ltd' LIMIT 1];
        Quote q = [SELECT Id, OpportunityId FROM Quote LIMIT 1];

        Competitor__c oppComp1 = new Competitor__c(Account__c = acc.Id, Opportunity__c = q.OpportunityId);
        insert oppComp1;

        Competitor__c duplicateComp = new Competitor__c(Account__c = acc.Id, Opportunity__c = q.OpportunityId);

        Test.startTest();
        try {
            insert duplicateComp;
            Assert.fail('The uniqueness engine should have blocked this duplicate insertion.');
        } catch (DmlException e) {
            Assert.isTrue(e.getMessage().contains('This account is already related to this opportunity through a competitor'), 
                'Expected Opportunity specific error message. Got: ' + e.getMessage());
        }
        Test.stopTest();
    }

    @isTest
    static void testBulkOperations() {
        List<Account> accounts = [SELECT Id FROM Account];
        Quote q = [SELECT Id, OpportunityId FROM Quote LIMIT 1];

        List<Competitor__c> bulkList = new List<Competitor__c>();
        for (Account acc : accounts) {
            bulkList.add(new Competitor__c(Account__c = acc.Id, Quote__c = q.Id));
        }

        Test.startTest();
        // Insert multiple discrete competitors at the same time
        insert bulkList;
        Test.stopTest();

        // Verify all elements successfully processed without hitting governor execution limits
        List<Competitor__c> totalComps = [SELECT Id FROM Competitor__c WHERE Opportunity__c = :q.OpportunityId];
        Assert.areEqual(2, totalComps.size(), 'Both accounts should have been successfully matched to the parent Opportunity.');
    }
}