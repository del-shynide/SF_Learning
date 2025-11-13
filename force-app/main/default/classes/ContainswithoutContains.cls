public class ContainswithoutContains 
{
	public static void SetDemo(string search)
    {
        integer count = 0;
        boolean found = false;
        Set<string> names = new Set<string>();
        names.add('Shivendra');		//0
        names.add('Debasish');		//1
        names.add('Anadi');			//2
        names.add('Bhumika');		//3
        names.add('Anushka');		//4
        names.add('Bhumika');			//5
        
        for(string name : names)
        {
            if (name == search)
            {
                count = count+1;
                break;
                //found = true;
            }
            //else
           // {
           //     found = false;
           // }
        }
         
            //if (found = true)
            if (count > 0)
            {
               System.debug('Name found in Set.');
            }
            else
            {
                System.debug('Name not found in Set.');
            }
        
}
}