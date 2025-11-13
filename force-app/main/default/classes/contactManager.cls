public with sharing class contactManager {
   @AuraEnabled(cacheable=true)
   public static List<contact> conMethod(){
    return [select id,name from contact];
   }
}