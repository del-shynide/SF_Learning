public class CollectionDemo 
{
	public static void ListDemo()
    {
        List<string> names = new List<string>();
        names.add('Shivendra');		//0
        names.add('Debasish');		//1
        names.add('Anadi');			//2
        names.add('Bhumika');		//3
        names.add('Anushka');		//4
        names.add('Bhumika');		//5
        //names.add(2,'Komal');		// ADD AT 2 AND REST GETS SHIFTED 1 INDEX
        
        for(string name : names)
        {
            System.debug(name);
        }
        //System.debug(names.get(3));
       // names.remove(2);
         // for(string name : names)
       // {
        //    System.debug(name);
       // }
        //System.debug(names.get(3));
        //size(): Gives the result.
        //System.debug(names.size());   
        //clear(): Clears the list.
        //names.clear();
        //System.debug(names.size());  
        //names.contains(''): It returns a boolean.
    }
    
    public static void SetDemo()
    {
        Set<string> names1 = new Set<string>();
        names1.add('Shivendra');		//0
        names1.add('Debasish');		//1
        names1.add('Anadi');			//2
        names1.add('Bhumika');		//3
        names1.add('Anushka');		//4
        names1.add('Bhumika');		//5
        //names.add(2,'Komal');		// ADD AT 2 AND REST GETS SHIFTED 1 INDEX
        
        for(string name : names1)
        {
            System.debug(name);
        }
  
	}
}