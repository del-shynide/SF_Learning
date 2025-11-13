public class DemoCollection 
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
        names.add(2,'Komal');		// ADD AT 2 AND REST GETS SHIFTED 1 INDEX
        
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
        List<string> names = new List<string>();
        names.add('Ram');		//0
        names.add('Shyam');		//1
        names.add('Ghanshyam');			//2
        Set<string> names2 = new Set<string>();
        names2.add('Amar');		//0
        names2.add('Akbar');		//1
        names2.add('Antony');			//2
        Set<string> names1 = new Set<string>();
        names1.add('Shivendra');	//0
        names1.add('Debasish');		//1
        names1.add('Anadi');		//2
        names1.add('Bhumika');		//3
        names1.add('Anushka');		//4
        names1.add('Bhumika');		//5
        //names.add(2,'Komal');		// ADD AT 2 AND REST GETS SHIFTED 1 INDEX
        names1.addall(names);
        names1.addall(names2);
        for(string name : names1)
        {
            System.debug(name);
        }
        names1.remove('Debasish');
        System.debug(names1.size());       
  
	}
     public static void MapDemo()
    {
        Map<Integer,string> myMap = new Map<integer,string>();//(<key,value>)
        myMap.put(1,'Value 1'); 
        myMap.put(1,'Value 2');  
        myMap.put(2,'Value 3');  
        myMap.put(3,'Value 4');  
        myMap.put(6,'Value 5');  
        myMap.put(9,'Value 6');  
        //myMap.containsKey() : Returns true or false
        System.debug(myMap.get(6));//(Key)
        myMap.remove(3);//Key
        for(string val :myMap.values())
            System.debug(val);
	}
}