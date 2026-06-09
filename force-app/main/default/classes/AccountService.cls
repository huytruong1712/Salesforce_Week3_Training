public with sharing class AccountService {
    public static void updateNewAccountDescription(List<Account> newAccount){
        for(Account acc : newAccount){
            if (acc.Description == null){
                acc.Description = 'This is a new account.';
            }
        }
    }
}