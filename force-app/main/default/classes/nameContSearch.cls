public with sharing class nameContSearch 
{
    @AuraEnabled(cacheable=True)
    public static List<contact> consearch(String names)
    {
        String n = '%'+names+'%';
        return [SELECT Name,Email,Account.Name FROM Contact WHERE Name LIKE :n];
    }


}