trigger DeleteError on Account (before delete) 
{
	if(trigger.isDelete)
    {
        for(Account a:Trigger.new)
        {
            if(a.Active__c=='Yes')
            {
                a.addError('Cannot delete an account');
			}
        }
	}
}