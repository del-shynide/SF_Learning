public with sharing class getAccwithParam {
        @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(integer numberofRecords){
         return [select id,name, phone from account LIMIT :numberofRecords ];
    }
    
}