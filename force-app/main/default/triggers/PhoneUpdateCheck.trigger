trigger PhoneUpdateCheck on Account (before insert) {
			 if(Trigger.isBefore == True && Trigger.isUpdate== True){
        List<Account> accList=Trigger.new;
        Map<Id,Account> oldMapValue=Trigger.oldMap;
        
        for(Account acc:accList){
            if(acc.Phone!=oldMapValue.get(acc.id).Phone){
                acc.Description='Phone is updated! Old value is: '
									+oldMapValue.get(acc.id).Phone
                    				+' & new value is: '+acc.Phone;
            }
        }
    }
}