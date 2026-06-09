public with sharing class AccountTriggerHandler{
    private List<Account> newAccount;
    private Map<Id, Account> oldMap;

    public AccountTriggerHandler(List<Account> newAccount, Map<Id, Account> oldMap) {
        this.newAccount = newAccount;
        this.oldMap = oldMap;
    }

    public void onBeforeInsert() {
        AccountService.updateNewAccountDescription(this.newAccount);
    }
}