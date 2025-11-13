trigger penTrigger on Pen__c (before delete,after delete) 
{
	if (trigger.isBefore == true && trigger.isDelete == true){
     penClass.penMethod1();
	}
    //if (trigger.isAfter == true && Trigger.isDelete = true){
     //penClass.penMethod2();
	//}
}