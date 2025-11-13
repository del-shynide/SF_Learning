trigger OpportunityTrigger on Opportunity (after insert) {
	    	 List<Account> acctoUpdate=new List<Account>();
    for(Opportunity o:Trigger.new){
        if(o.AccountId!=null){
            Account acc=new Account();
            acc.id=o.OwnerId;
            acc.Opportunity_Order_Number__c=o.OrderNumber__c;
            acctoUpdate.add(acc);
        }
    }
    if(!acctoUpdate.isEmpty()){
        update acctoUpdate;
    }
}