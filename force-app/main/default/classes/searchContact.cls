public with sharing class searchContact 
{
    @auraEnabled(cacheable=True)
    public static List<Contact> searchContact(String n) 
    {
        String searchKey='%'+n+'%';
      return [SELECT Name,Email,Account.Name FROM Contact WHERE Name LIKE :searchKey];
    }
}