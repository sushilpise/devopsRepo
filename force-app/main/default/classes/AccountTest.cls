@isTest
private class AccountTest {

    @isTest
    static void testCreateAccount() {
        // 1. Create an Account record in memory
        Account acc = new Account();
        acc.Name = 'Test Account';
        acc.Phone = '12345';
        // Add any other required or custom fields here

        // 2. Insert the record into the database
        Test.startTest();
        insert acc;
        Test.stopTest();
    }
}