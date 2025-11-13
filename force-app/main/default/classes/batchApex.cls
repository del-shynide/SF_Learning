global class batchApex implements Database.batchable<sObject>{
    global Database.QueryLocator start(Database.batchableContext BC){
        string query='Select id, name,description FROM Account';
        return Database.getQueryLocator(query);
        
    }
    global void execute(Database.batchableContext BC, List<Account> scope){
        
        for(Account a:scope){
            if(a.description == null){
                a.Description ='Please fill details';
            }
            update scope;
        }
    }
    global void finish(Database.batchableContext BC){
        
    }
      
}