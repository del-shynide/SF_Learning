public class Sample {
    public string AutoProp{set;get;}		//AUTOMATIC PROPERTY
    private String name;
    private Integer age;
    string dat;
    public Integer Age1{					//PROPERTY
        set{
            if(value>=0 && value <=100)
            age = value;					//VALUE IS IDENTIFIER
            else
                System.debug('Invalid age. Age must be between 1 and 100');
        }		//AGE IS PASSED THROUGH PROPERTY TO CHECK VALIDATION
        get
        {
            return age;
        }
    }
    public string dat1{
        set{
            
        }
        
        get{
           
            return dat;
        }
    }
    
    public Sample(){						//DEFAULT CONSTRUCTOR
        name = '';
        age1 = 0;
        dat = 'date.newInstance(2024,12,12)';
    }
    public Sample(string n, integer a,string d){		//PARAMETERIZED CONSTRUCTOR
        name = n;
        age1 = a;
        dat1 = d;
        
    }
    public void getDetails()
    {
        system.debug(name);
        system.debug(age1);
        system.debug(dat1);
        
    }

}