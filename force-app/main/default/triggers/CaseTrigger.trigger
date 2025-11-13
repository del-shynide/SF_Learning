trigger CaseTrigger on Case (before insert) {
	List<Account> acctoUpdate=new List<Account>();
    for(Case c:Trigger.new){
        if(c.AccountId!=null){
            Account acc=new Account();
            acc.id=c.AccountId;
            acc.Latest_Case_Number__c=c.CaseNumber;
            acctoUpdate.add(acc);
        }
    }
    if(!acctoUpdate.isEmpty()){
        update acctoUpdate;
    }
}