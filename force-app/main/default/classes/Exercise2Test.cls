@isTest
private class Exercise2Test {

    @isTest
    static void testContactCounting() {
        // Create an Account
        Account acc = new Account(Name = 'Exercise 2 Test Account');
        insert acc;

        // Create 3 contacts: 2 matching the rules, 1 not matching
        List<Contact> cons = new List<Contact>();
        cons.add(new Contact(LastName = 'Smith', FirstName = 'John', AccountId = acc.Id)); // Matches Smith
        cons.add(new Contact(LastName = 'Doe', FirstName = null, AccountId = acc.Id));    // Matches empty FirstName
        cons.add(new Contact(LastName = 'Taylor', FirstName = 'Robert', AccountId = acc.Id)); // Does not match

        Test.startTest();
        insert cons;
        Test.stopTest();

        // Verify the Account field was updated to 2
        Account checkedAcc = [SELECT Contacts_Count__c FROM Account WHERE Id = :acc.Id];
        Assert.areEqual(2, checkedAcc.Contacts_Count__c, 'The count should equal 2');
    }
}