trigger ContactPhoneUpdate on Account (before insert) {
		if(Trigger.isAfter == True && Trigger.isUpdate== true){
         List<Account> accList=Trigger.new;
        Map<Id,Account> oldMapValue=Trigger.oldMap;
        List<Contact> conList=new List<Contact>();
        Map<Id,Account> acctoAccountMap=new Map<Id,Account>();
        
        for(Account a:accList){
            if((a.Phone!=null && a.Phone!=oldMapValue.get(a.Id).Phone) && oldMapValue!=null){
                acctoAccountMap.put(a.id,a);
            }
        }
        
        for(Contact con:[SELECT Id,HomePhone,AccountId FROM Contact WHERE AccountId IN: acctoAccountMap.keySet()]){ 
            if(acctoAccountMap.containsKey(con.AccountId)){
                con.HomePhone=acctoAccountMap.get(con.AccountId).Phone;
                conList.add(con);
            }
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
}