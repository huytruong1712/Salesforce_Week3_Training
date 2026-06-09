@isTest
private class AccountTriggerTest {

    @isTest
    static void testAccountDescriptionTrigger() {
        List<Account> accList = new List<Account>();

        for(Integer i = 0; i < 10; i++) {
            if(Math.mod(i, 2) == 0) {
                accList.add(new Account(Name = 'Test Account ' + i, Description = null));
            } else {
                accList.add(new Account(Name = 'Test Account ' + i, Description = 'Existing Description'));
            }
        }

        Test.startTest();
        insert accList;
        Test.stopTest();

        Map<Id, Account> updatedAccounts = new Map<Id, Account>([
            SELECT Description FROM Account WHERE Id IN :accList
        ]);

        for(Integer i = 0; i < accList.size(); i++) {
            Id accId = accList[i].Id;
            // Lấy data từ Map ra để so sánh (không tốn chi phí Query)
            Account acc = updatedAccounts.get(accId); 
            
            if(Math.mod(i, 2) == 0) {
                System.assertEquals('This is a new account.', acc.Description);
            } else {
                System.assertEquals('Existing Description', acc.Description);
            }
        }
    }
}