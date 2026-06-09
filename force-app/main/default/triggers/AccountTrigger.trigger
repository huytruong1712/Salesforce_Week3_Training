trigger AccountTrigger on Account(before insert){
    AccountTriggerHandler handler = new AccountTriggerHandler(Trigger.new, Trigger.oldMap);

    if(Trigger.isBefore && Trigger.isInsert){
        handler.onBeforeInsert();
    }
}