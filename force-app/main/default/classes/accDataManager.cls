public with sharing class accDataManager {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccount(){
        return [SELECT id,name,phone,AnnualRevenue,Industry FROM Account LIMIT 10];
    }
}