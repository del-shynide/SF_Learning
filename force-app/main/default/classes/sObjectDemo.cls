public class sObjectDemo {
	public static void Method1()
    {
        //Account ac1 = [select Name, AccountNumber, Phone, Industry from Account where Name = 'GenePoint'];
        List<Account> accs = [select Name, AccountNumber, Phone, Industry from Account];
        for(Account ac1 : accs)
        {
             System.debug(ac1.Name + ' : ' + ac1.AccountNumber + ' : ' + ac1.Phone  + ' : ' + ac1.Industry);
        }
        //System.debug(ac1.Name);
        //System.debug(ac1.AccountNumber);
        //System.debug(ac1.Phone);
        //System.debug(ac1.Industry);
    }


// DML

	public static void Method2()		// insert
	{
    	Account ac1 = new Account(Name = 'New Account 1', AccountNumber = 'New-0001');
    	Account ac2 = new Account(Name = 'New Account 2', AccountNumber = 'New-0002');
		Account ac3 = new Account(Name = 'New Account 3', AccountNumber = 'New-0003');
		Account ac4 = new Account(Name = 'New Account 4', AccountNumber = 'New-0004');        
        //insert ac1; //inserted 1 record using 1 DML statement
        List<Account> accs = new List<Account>();
        accs.add(ac2);
        accs.add(ac3);
        accs.add(ac4);
        insert accs;		//inserted the list inserted 3 records using 1 DML statement
	}
    
    public static void Method3()		//insert contact in new created account
	{
    	Account ac1 = new Account(Name = 'New Account 5', AccountNumber = 'New-0005');    
        insert ac1; 
        Contact con1 = new Contact(LastName = 'Jena', FirstName = 'Bhumika',Gender__c ='Female', AccountId = ac1.Id);
        insert con1;
	}
    
     public static void Method4()		//insert contact in existing account
	{
    	Account ac2 = [select Id from Account where Name = 'GenePoint'];    
        System.debug(ac2.Id);
        //insert ac1; 
        Contact con2 = new Contact(LastName = 'Jena', FirstName = 'Bhumika',Gender__c ='Female', AccountId = ac2.Id);
        insert con2;
	}
    public static void Method5()		//update existing account 
	{
    	Account ac1 = [select Name, Phone, Website from Account where Name = 'GenePoint'];
        ac1.Phone = '9234121446';
        ac1.Website = 'http://www.genepoint.com';
        update ac1;
	}
    public static void Method6()		//update existing account 
	{
    	Account ac1 = [select Id from Account where Name = 'GenePoint'];
        List<Opportunity> opps =  [select Name, Amount from Opportunity where AccountId=:ac1.Id ];//colon(:) only for SOQL Queries
        for(Opportunity op1 : opps)
        {
             op1.Amount = op1.Amount + 20000;
        }
        update opps;
     }
         public static void Method7()		//insert contact in existing account
	{
    	Account ac2 = [select Id from Account where Name = 'New Account 1'];    
        System.debug(ac2.Id);
        delete ac2; 
    }    
}