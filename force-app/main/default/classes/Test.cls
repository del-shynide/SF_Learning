public class Test {
    private integer scoredmarks = 0;	//INITIALISED SO THAT IT HAS A VALUE OTHERWISE IF VALUE IS ENTERED ABOVE MAX MARKS IT STORES NULL AND NULL * 100 IS INVALID
    public integer scoredmarks1{
        set{
            if(value>=0 && value <=Test.maximummarks)
            scoredmarks = value;	
            else
                System.debug('Invalid marks. Marks must be between 0 and maximum marks');
        }
        get{
            return scoredmarks;
        }
    }
    public static integer maximummarks{get;set;}
    static{
        maximummarks = 50;
    }
    public Test(){
        scoredmarks1 = 0;
    }
    public Test(integer score){
        scoredmarks1 = score;
    }
    public integer GetPercentage(){
        integer percent = scoredmarks1 * 100/maximummarks;
        return percent;
    }
}