trigger PreventAccountRecored on Account (before update) 
{
	if(Trigger.isBefore && Trigger.isDelete) 
         {
		    List<Opportunity> oppr = [SELECT ID, AccountId From Opportunity Where AccountId =: Trigger.old];
				if(!oppr.isEmpty() && oppr.size() > 0 ) 
                {
            		for(Account acc: Trigger.old ) 
                    {
                		acc.addError('You cannot delete this Account it has  Opportunity related to it.');
            		}
        		}
    	}
}